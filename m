From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.scipy: Fix build failure
Date: Wed, 29 Jul 2026 14:24:44 +0000
Message-ID: <547098.rc3675180149@nixpkgs.nixlore.dev>
In-Reply-To: <547098.patch.727c76090d4b@nixpkgs.nixlore.dev>
References: <547098@nixpkgs.nixlore.dev> <547098.patch.727c76090d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547098#discussion_r3675180149
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -104,6 +104,10 @@ buildPythonPackage (finalAttrs: {
>      # precision issues on at least some x86_64 and aarch64
>      # see: https://github.com/scipy/scipy/issues/25488
>      "test_nyquist"
> +    # occasional failure caused by the non-deterministic (across python version

Is this issue occasional? Meaning, non-deterministic? I thought it is pretty consistent...
