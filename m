From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jax: Include only jax.*
Date: Tue, 05 May 2026 03:03:23 +0000
Message-ID: <513477.rc3185811443@nixpkgs.nixlore.dev>
In-Reply-To: <513477.patch.e87d72216a12@nixpkgs.nixlore.dev>
References: <513477@nixpkgs.nixlore.dev> <513477.patch.e87d72216a12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513477#discussion_r3185811443
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
> @@ -6,6 +6,7 @@
>    lapack,
>    buildPythonPackage,
>    fetchFromGitHub,
> +  fetchpatch,

y not fetchpatch2?
