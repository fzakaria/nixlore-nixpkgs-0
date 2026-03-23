From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libreoffice-fresh: 25.8.2.2 -> 26.2.1.2, libreoffice-still: 25.2.6.2 -> 25.8.5.2, libreoffice-collabora: 25.04.1-1 -> 25.04.9-4
Date: Mon, 23 Mar 2026 20:34:53 +0000
Message-ID: <502046.rc2977449720@nixpkgs.nixlore.dev>
In-Reply-To: <502046.rc2972410430@nixpkgs.nixlore.dev>
References: <502046@nixpkgs.nixlore.dev> <502046.rc2972410430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502046#discussion_r2977449720
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libetonyek/package.nix b/pkgs/by-name/li/libetonyek/package.nix
> @@ -14,16 +15,25 @@
>    mdds,
>    zlib,
>  }:
> -
> +let
> +  mdds_1_2 = mdds.overrideAttrs {

Good catch, it's 2.1.
