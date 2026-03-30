From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: 1.24.0 -> 1.25.0
Date: Mon, 30 Mar 2026 08:03:32 +0000
Message-ID: <501905.rc3008189087@nixpkgs.nixlore.dev>
In-Reply-To: <501905.patch.28a604bbcd44@nixpkgs.nixlore.dev>
References: <501905@nixpkgs.nixlore.dev> <501905.patch.28a604bbcd44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501905#discussion_r3008189087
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

Why do we still need docbook if they're using mdbook now?
