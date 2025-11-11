From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cryptpad: 2025.6.0 -> 2025.9.0
Date: Tue, 11 Nov 2025 06:27:17 +0000
Message-ID: <460298.rc2513000216@nixpkgs.nixlore.dev>
In-Reply-To: <460298.rc2512678381@nixpkgs.nixlore.dev>
References: <460298@nixpkgs.nixlore.dev> <460298.rc2512678381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460298#discussion_r2513000216
X-GitHub-Login: eljamm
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

Yup, thanks for the followup. I'll have a look at this, today, and if we can't figure out the darwin failure I suppose it would be better to mark it as broken.
