From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nbconvert: 7.16.6 -> 7.17.1
Date: Wed, 22 Apr 2026 22:10:17 +0000
Message-ID: <512543.rc3127174836@nixpkgs.nixlore.dev>
In-Reply-To: <512543.patch.814e47066891@nixpkgs.nixlore.dev>
References: <512543@nixpkgs.nixlore.dev> <512543.patch.814e47066891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512543#discussion_r3127174836
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbconvert/default.nix b/pkgs/development/python-modules/nbconvert/default.nix
> @@ -23,21 +22,14 @@
>    pytestCheckHook,
>  }:
>  
> -let
> -  # see https://github.com/jupyter/nbconvert/issues/1896
> -  style-css = fetchurl {

Why is this change part of the upgrade? I see the linked issue was closed in 2022. But I don't see anything relevant in the changelog.
