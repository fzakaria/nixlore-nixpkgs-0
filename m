From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acc: fix build with cmake 4
Date: Wed, 08 Oct 2025 21:33:50 +0000
Message-ID: <449710.rc2415084049@nixpkgs.nixlore.dev>
In-Reply-To: <449710.rc2413727822@nixpkgs.nixlore.dev>
References: <449710@nixpkgs.nixlore.dev> <449710.rc2413727822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449710#discussion_r2415084049
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/acc/package.nix b/pkgs/by-name/ac/acc/package.nix
> @@ -6,13 +6,13 @@
>  }:
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "acc";
> -  version = "1.60";
> +  version = "1.60-unstable-03-26-2025";

Added a patch.
