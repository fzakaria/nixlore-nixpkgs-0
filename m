From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stirling-pdf: 1.5.0 -> 2.4.5; stirling-pdf-desktop: init at 2.4.5
Date: Fri, 16 Jan 2026 12:12:24 +0000
Message-ID: <480680.rc2698290592@nixpkgs.nixlore.dev>
In-Reply-To: <480680.patch.f71c6ec3c926@nixpkgs.nixlore.dev>
References: <480680@nixpkgs.nixlore.dev> <480680.patch.f71c6ec3c926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480680#discussion_r2698290592
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
> @@ -32,13 +32,13 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "stirling-pdf" + lib.optionalString isDesktopVariant "-desktop";
> -  version = "2.1.5";
> +  version = "2.2.0";

Your commit message and the actual commit mention 2.2.0.

Your PR title mentions 2.3.0.
