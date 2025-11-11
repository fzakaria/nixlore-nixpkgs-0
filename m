From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cryptpad: 2025.6.0 -> 2025.9.0
Date: Tue, 11 Nov 2025 09:58:51 +0000
Message-ID: <460298.rc2513580557@nixpkgs.nixlore.dev>
In-Reply-To: <460298.rc2512678381@nixpkgs.nixlore.dev>
References: <460298@nixpkgs.nixlore.dev> <460298.rc2512678381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460298#discussion_r2513580557
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -127,10 +140,14 @@ buildNpmPackage {
>      owner = "cryptpad";
>      repo = "cryptpad";
>      tag = version;
> -    hash = "sha256-R8Oonrnb1tqvl1zTkWv5Xv/f8bFtUljD6X/re72IvsU=";
> +    hash = "sha256-8XScBhkJstV6TxI0eTFewwjznL5WepsvmTrKXYW6SEc=";
> +    # case-insensitive file results in different hash on darwin, rename to avoid collision

Oh!
I'm curious how the chainpad module works on darwin but if it works I'm happy to roll with this, thank you!
