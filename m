From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balatro: rename conflicting src attribute
Date: Fri, 05 Jun 2026 20:35:00 +0000
Message-ID: <528116.rc3365237412@nixpkgs.nixlore.dev>
In-Reply-To: <528116.rc3365141502@nixpkgs.nixlore.dev>
References: <528116@nixpkgs.nixlore.dev> <528116.rc3365141502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528116#discussion_r3365237412
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/balatro/package.nix b/pkgs/by-name/ba/balatro/package.nix
> @@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>              and run
>  
> -            nix-store --add-fixed sha256 Balatro.exe
> +            nix-store --add-fixed sha256 Balatro-${finalAttrs.version}.exe

Wait, if it's named `Balatro.exe`, then for `--add-fixed` to work, doesn't it need to be `Balatro.exe`?

And isn't the name in `requireFile` just the one that gets logged in the warning?
