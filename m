From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] or-tools: fix python installation in sandbox
Date: Sat, 24 Jan 2026 09:10:18 +0000
Message-ID: <483150.rc2723901918@nixpkgs.nixlore.dev>
In-Reply-To: <483150.rc2723137759@nixpkgs.nixlore.dev>
References: <483150@nixpkgs.nixlore.dev> <483150.rc2723137759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483150#discussion_r2723901918
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magic-vlsi/package.nix b/pkgs/by-name/ma/magic-vlsi/package.nix
> @@ -16,21 +17,35 @@
> [...]
>    version = "8.3.573";
>  
>    src = fetchFromGitHub {
>      owner = "RTimothyEdwards";
>      repo = "magic";
> -    tag = version;
> +    tag = finalAttrs.version;
>      sha256 = "sha256-P5qfMsn3DGHjeF7zsZWeG9j38C6j5UEwUqGyjaEVO1E=";

I also fixed this in the magic PR.
