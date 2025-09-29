From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoVendor: fix dir name collision
Date: Mon, 29 Sep 2025 21:37:24 +0000
Message-ID: <447298.c3349141637@nixpkgs.nixlore.dev>
In-Reply-To: <447298@nixpkgs.nixlore.dev>
References: <447298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447298#issuecomment-3349141637
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tested if it *actually* works? By this I mean that it uses one directory for first source and the other directory for the second source

If yes, amazing.
But, please explain why cargo would look for the hash of the source string at the end of the source and where it is documented in the cargo docs. (or cargo sources)
I worry that it's only working because it is using only one of the directories for both different source values.

---

There is already an effort for fixing this that is tested to work: https://github.com/NixOS/nixpkgs/pull/387337
But if there is actually a simpler solution, then great.
