From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: 1.24.0 -> 1.25.0
Date: Sat, 18 Apr 2026 08:04:45 +0000
Message-ID: <501905.rc3104839597@nixpkgs.nixlore.dev>
In-Reply-To: <501905.rc3008189087@nixpkgs.nixlore.dev>
References: <501905@nixpkgs.nixlore.dev> <501905.rc3008189087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501905#discussion_r3104839597
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wayland/default.nix b/pkgs/development/libraries/wayland/default.nix
> @@ -68,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
>      libxslt
>      xmlto
>      python3
> +    mdbook
>      docbook_xml_dtd_45
>      docbook_xsl

I see. The XSL is required because the man pages still use it.  It builds for me without either of the DTDs though.
