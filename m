From: "shunueda" <shunueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] proton-pass: enable on darwin
Date: Sat, 27 Dec 2025 15:01:37 +0000
Message-ID: <472021.rc2649177775@nixpkgs.nixlore.dev>
In-Reply-To: <472021.rc2649015825@nixpkgs.nixlore.dev>
References: <472021@nixpkgs.nixlore.dev> <472021.rc2649015825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472021#discussion_r2649177775
X-GitHub-Login: shunueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-pass/darwin.nix b/pkgs/by-name/pr/proton-pass/darwin.nix
> @@ -0,0 +1,34 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation {
> +  inherit
> +    pname
> +    version
> +    meta
> +    ;

Fixed. I agree it's a weird indentation; I thought the formatter did it until I found out that I did it 😅
