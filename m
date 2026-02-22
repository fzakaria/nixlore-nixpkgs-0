From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.10.7 -> 3.10.8
Date: Sun, 22 Feb 2026 07:28:29 +0000
Message-ID: <492715.rc2837299684@nixpkgs.nixlore.dev>
In-Reply-To: <492715.rc2837239234@nixpkgs.nixlore.dev>
References: <492715@nixpkgs.nixlore.dev> <492715.rc2837239234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492715#discussion_r2837299684
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postfix/package.nix b/pkgs/by-name/po/postfix/package.nix
> @@ -74,11 +74,11 @@ let
> [...]
>    pname = "postfix";
> -  version = "3.10.7";
> +  version = "3.10.8";
>  
>    src = fetchurl {
> -    url = "https://de.postfix.org/ftpmirror/official/postfix-${finalAttrs.version}.tar.gz";
> -    hash = "sha256-/NP/cIBq5/CoLntcMB4vT8+mpomi27Oz8bXlIIEVeIo=";
> +    url = "https://ftp.fu-berlin.de/unix/mail/postfix/official/postfix-${finalAttrs.version}.tar.gz";

Done
