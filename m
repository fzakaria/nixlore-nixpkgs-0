From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmscon: 10.0.0 -> 10.0.2
Date: Wed, 29 Jul 2026 13:36:32 +0000
Message-ID: <528118.rc3674761124@nixpkgs.nixlore.dev>
In-Reply-To: <528118.patch.55e3dee99cae@nixpkgs.nixlore.dev>
References: <528118@nixpkgs.nixlore.dev> <528118.patch.55e3dee99cae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528118#discussion_r3674761124
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix
> @@ -75,13 +76,16 @@ stdenv.mkDerivation (finalAttrs: {
>      docbook_xml_dtd_42
>      python3
>      ncurses
> +    zlib

What's the reason for adding zlib to nativeBuildInputs?
