From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnum4: build offline html documentation
Date: Sun, 11 Oct 2026 21:16:41 +0000
Message-ID: <572806.rc4243254039@nixpkgs.nixlore.dev>
In-Reply-To: <572806.rc4243194951@nixpkgs.nixlore.dev>
References: <572806@nixpkgs.nixlore.dev> <572806.rc4243194951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572806#discussion_r4243254039
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnum4/package.nix b/pkgs/by-name/gn/gnum4/package.nix
> @@ -74,4 +75,22 @@ stdenv.mkDerivation (finalAttrs: {
>      platforms = lib.platforms.unix ++ lib.platforms.windows;
>    };
>  
> +  passthru = {

Updated.
