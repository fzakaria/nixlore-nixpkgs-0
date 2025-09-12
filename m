From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.vscode-remote-ssh: drop
Date: Fri, 12 Sep 2025 19:07:11 +0000
Message-ID: <442430.r3218450574@nixpkgs.nixlore.dev>
In-Reply-To: <442430@nixpkgs.nixlore.dev>
References: <442430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442430#pullrequestreview-3218450574
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I am on the edge, but personally am not for dropping of the test. The actual plugin feels kinda fragile due to the patching we are doing so having a test that can validate it works feels good, especially since this also validates that remote-ssh works with a NixOS target, which is important to know. It just feels like something somebody has to go through and properly get working again. The comment is also a little misleading looking in Hydra I can see it /was/ passing between these dates roughly
- 2024-04-07  -> 2024-07-07 (very inconsistent way more timeouts than passing)
- 2024-09-11 -> 2025-01-17 (consistent passing)
- 2025-02-07 -> 2025-03-28 (consistent passing)

That being said this message is not me volunteering to be the test's maintainer going forward and just creating work for others, so dropping it may still be the right move if nobody steps up to maintain. 

Consider this a non-blocking NACK, but I think further justification would be needed for a drop
