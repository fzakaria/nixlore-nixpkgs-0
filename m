From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] virtualbox: 7.1.12 -> 7.2.0
Date: Wed, 27 Aug 2025 01:05:56 +0000
Message-ID: <435491.rc2302532747@nixpkgs.nixlore.dev>
In-Reply-To: <435491.patch.769479a61039@nixpkgs.nixlore.dev>
References: <435491@nixpkgs.nixlore.dev> <435491.patch.769479a61039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435491#discussion_r2302532747
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -266,7 +266,6 @@ stdenv.mkDerivation (finalAttrs: {
>        ./qt-dependency-paths.patch
>        # https://github.com/NixOS/nixpkgs/issues/123851
>        ./fix-audio-driver-loading.patch
> -      ./fix-graphics-driver-loading.patch

If this file isn't used anywhere else please also delete it from the tree (`git rm [file]`)
