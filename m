From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] organicmaps: 2026.05.27-11 -> 2026.07.23-6
Date: Sun, 26 Jul 2026 11:18:21 +0000
Message-ID: <545737.rc3652360443@nixpkgs.nixlore.dev>
In-Reply-To: <545737.patch.1762d66add74@nixpkgs.nixlore.dev>
References: <545737@nixpkgs.nixlore.dev> <545737.patch.1762d66add74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545737#discussion_r3652360443
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/organicmaps/package.nix b/pkgs/by-name/or/organicmaps/package.nix
> @@ -85,6 +79,17 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    env.NIX_CFLAGS_COMPILE = "-I${lib.getDev utf8cpp}/include/utf8cpp";
>  
> +  # The build system tries to install the vendored libblake3,

Can we devendor it?
