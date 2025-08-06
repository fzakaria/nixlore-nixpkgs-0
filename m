From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picocrypt: 1.48 -> 1.49
Date: Wed, 06 Aug 2025 03:42:35 +0000
Message-ID: <430820.rc2255787974@nixpkgs.nixlore.dev>
In-Reply-To: <430820.rc2255786114@nixpkgs.nixlore.dev>
References: <430820@nixpkgs.nixlore.dev> <430820.rc2255786114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430820#discussion_r2255787974
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picocrypt/package.nix b/pkgs/by-name/pi/picocrypt/package.nix
> @@ -70,7 +70,7 @@ buildGoModule (finalAttrs: {
>      description = "Very small, very simple, yet very secure encryption tool, written in Go";
>      homepage = "https://github.com/Picocrypt/Picocrypt";
>      changelog = "https://github.com/Picocrypt/Picocrypt/blob/${finalAttrs.version}/Changelog.md";
> -    license = lib.licenses.gpl3Only;
> +    license = lib.licenses.gpl3Plus;

I guess I'll go with gpl3Only for now.
Edit: Looks like it's explicitly stated here: https://github.com/Picocrypt/Picocrypt/commit/c4b344958a1fcf354854967002a416ab29c1188f
