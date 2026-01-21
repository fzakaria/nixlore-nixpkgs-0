From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] various: move to `pkgs/by-name`
Date: Wed, 21 Jan 2026 08:08:39 +0000
Message-ID: <480855.rc2711414528@nixpkgs.nixlore.dev>
In-Reply-To: <480855.patch.afc6abd35217@nixpkgs.nixlore.dev>
References: <480855@nixpkgs.nixlore.dev> <480855.patch.afc6abd35217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480855#discussion_r2711414528
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcxxrt/package.nix b/pkgs/by-name/li/libcxxrt/package.nix
> @@ -1,12 +1,20 @@
> [...]
>    fetchFromGitHub,
>    cmake,
>    unstableGitUpdater,
>  }:
> -
> -stdenv.mkDerivation {
> +let
> +  stdenv' =

Same
