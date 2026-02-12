From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_transmission=5F4:_4.0.6_=E2=86=92_4.1.0?=
Date: Thu, 12 Feb 2026 15:02:24 +0000
Message-ID: <457906.rc2799396895@nixpkgs.nixlore.dev>
In-Reply-To: <457906.patch.d3f0b664a120@nixpkgs.nixlore.dev>
References: <457906@nixpkgs.nixlore.dev> <457906.patch.d3f0b664a120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457906#discussion_r2799396895
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
> @@ -147,6 +138,8 @@ stdenv.mkDerivation (finalAttrs: {
>      miniupnpc
>      openssl
>      pcre
> +    rapidjson
> +    small
>      utf8cpp
>      zlib

not sure if wide-integer is only used from here in a new version
