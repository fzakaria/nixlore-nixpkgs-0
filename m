From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fix
Date: Wed, 12 Aug 2026 10:43:30 +0000
Message-ID: <548582.rc3765668925@nixpkgs.nixlore.dev>
In-Reply-To: <548582.rc3744986374@nixpkgs.nixlore.dev>
References: <548582@nixpkgs.nixlore.dev> <548582.rc3744986374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548582#discussion_r3765668925
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cython/0.nix b/pkgs/development/python-modules/cython/0.nix
> @@ -79,6 +67,27 @@ buildPythonPackage rec {
> [...]
> +
> +  nativeCheckInputs = [
> +    gdb
> +    numpy
> +    ncurses
> +  ];
> +
> +  env.LC_ALL = "en_US.UTF-8";

Done in https://github.com/NixOS/nixpkgs/pull/548582#issuecomment-5265636892
