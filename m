From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.jax[lib]: 0.6.2 -> 0.7.1
Date: Sat, 30 Aug 2025 17:23:48 +0000
Message-ID: <427588.rc2312031099@nixpkgs.nixlore.dev>
In-Reply-To: <427588.patch.352643aea12c@nixpkgs.nixlore.dev>
References: <427588@nixpkgs.nixlore.dev> <427588.patch.352643aea12c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427588#discussion_r2312031099
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/distrax/default.nix b/pkgs/development/python-modules/distrax/default.nix
> @@ -31,8 +31,23 @@ buildPythonPackage rec {
>        url = "https://github.com/google-deepmind/distrax/commit/c02708ac46518fac00ab2945311e0f2ee32c672c.patch";
>        hash = "sha256-hFNXKoA1b5I6dzhwTRXp/SnkHv89GI6tYwlnBBHwG78=";
>      })
> +    # https://github.com/google-deepmind/distrax/pull/289
> +    (fetchpatch {

nit: fetchpatch2?
