From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] rustplatform.cargoSetupHook: force common system libs
Date: Tue, 13 Oct 2026 21:29:54 +0000
Message-ID: <537108.c6155608467@nixpkgs.nixlore.dev>
In-Reply-To: <537108@nixpkgs.nixlore.dev>
References: <537108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537108#issuecomment-6155608467
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd love feedback from @whispersofthedawn on this PR.

If not for an earlier merge by someone else, i'll see what it takes to build my jumphost server with these changes, push fixes as they become necessary, and hit the button once i am done (i.e., once a relatively standard and small-ish system builds successfully). ZHF will have the "swarm" fix a bunch of the issues this'll cause, i think this is actually a good time. Breaks are loud, trivial to fix, and fixes are eligible for backport where necessary.
