From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] karakeep: 0.27.0 -> 0.29.1 and add (gnu)tar for CLI command
Date: Thu, 18 Dec 2025 10:29:49 +0000
Message-ID: <470153.c3669591269@nixpkgs.nixlore.dev>
In-Reply-To: <470153@nixpkgs.nixlore.dev>
References: <470153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470153#issuecomment-3669591269
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mistakenly thought this was related to the cli tag, but the hash mismatch must be my mistake. I keep forgetting to remove old hashes and replacing with lib.fakeHash. Sorry.

I have a new PR open, #471957, with fixes for the three CVEs related to React2Shell.
