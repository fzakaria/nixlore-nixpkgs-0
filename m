From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jax: Include only jax.*
Date: Tue, 05 May 2026 22:22:46 +0000
Message-ID: <513477.rc3191917705@nixpkgs.nixlore.dev>
In-Reply-To: <513477.rc3185811443@nixpkgs.nixlore.dev>
References: <513477@nixpkgs.nixlore.dev> <513477.rc3185811443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513477#discussion_r3191917705
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
> @@ -6,6 +6,7 @@
>    lapack,
>    buildPythonPackage,
>    fetchFromGitHub,
> +  fetchpatch,

For simple cases, it doesn't matter. Both have pros & cons AFAIK.
