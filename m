From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {kicad, timeshift}: use `util-linuxMinimal`, refactor, cleanup
Date: Wed, 03 Sep 2025 14:04:27 +0000
Message-ID: <439857.rc2319096128@nixpkgs.nixlore.dev>
In-Reply-To: <439857.patch.8cd6c6f1f6ce@nixpkgs.nixlore.dev>
References: <439857@nixpkgs.nixlore.dev> <439857.patch.8cd6c6f1f6ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439857#discussion_r2319096128
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -60,6 +59,7 @@
>    debug,
>    sanitizeAddress,
>    sanitizeThreads,
> +  ...

Why are you adding "..." here? Is it because some other code still provided the (unused) baseName parameter? If so, shouldn't we fix the calling code instead?
