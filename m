From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacious: darwin support
Date: Sun, 24 Aug 2025 10:16:33 +0000
Message-ID: <436418.rc2296601138@nixpkgs.nixlore.dev>
In-Reply-To: <436418.patch.b6ad8f074f5c@nixpkgs.nixlore.dev>
References: <436418@nixpkgs.nixlore.dev> <436418.patch.b6ad8f074f5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436418#discussion_r2296601138
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audacious-bare/package.nix b/pkgs/by-name/au/audacious-bare/package.nix
> @@ -54,7 +55,7 @@ stdenv.mkDerivation rec {
>        ttuegel
>        thiagokokada
>      ];
> -    platforms = lib.platforms.linux;
> +    platforms = lib.platforms.unix;

```suggestion
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
```
