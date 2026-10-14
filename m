From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: Rephrase doc-comment of 'legacyPackages'
Date: Wed, 14 Oct 2026 12:10:40 +0000
Message-ID: <565820.rc4270561601@nixpkgs.nixlore.dev>
In-Reply-To: <565820.patch.dc2eef0b0d34@nixpkgs.nixlore.dev>
References: <565820@nixpkgs.nixlore.dev> <565820.patch.dc2eef0b0d34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565820#discussion_r4270561601
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -207,14 +207,27 @@
>  
>          The "legacy" in `legacyPackages` doesn't imply that the packages exposed
>          through this attribute are "legacy" packages. Instead, `legacyPackages`

'The "legacy" doesn't imply that the packages are "legacy"' — could be clearer. Perhaps clarify that legacy here does not mean "old" or "outdated", but rather in the sense of "original" and "from Nixpkgs", because Flakes do things differently.
