From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quartz-wm: 1.3.1 -> 1.3.2; modernize
Date: Sun, 24 Aug 2025 14:28:38 +0000
Message-ID: <435463.rc2296684313@nixpkgs.nixlore.dev>
In-Reply-To: <435463.patch.4a3a6d3c8f50@nixpkgs.nixlore.dev>
References: <435463@nixpkgs.nixlore.dev> <435463.patch.4a3a6d3c8f50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435463#discussion_r2296684313
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/quartz-wm/default.nix b/pkgs/servers/x11/quartz-wm/default.nix
> @@ -1,28 +1,30 @@
> [...]
> +  xorg,
>  }:
>  
> -let
> -  version = "1.3.1";
> -in
> -stdenv.mkDerivation {
> +stdenv.mkDerivation rec {

Well while we're at it, lets use `finalAttrs` directly
