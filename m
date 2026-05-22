From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.random2: update & big rework
Date: Fri, 22 May 2026 22:25:58 +0000
Message-ID: <523000.rc3291463528@nixpkgs.nixlore.dev>
In-Reply-To: <523000.patch.a3981f6d7e9c@nixpkgs.nixlore.dev>
References: <523000@nixpkgs.nixlore.dev> <523000.patch.a3981f6d7e9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523000#discussion_r3291463528
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/random2/default.nix b/pkgs/development/python-modules/random2/default.nix
> @@ -26,9 +28,11 @@ buildPythonPackage rec {
>      })
>    ];
>  
> +  build-system = [ setuptools ];
> +
>    meta = {
>      homepage = "http://pypi.python.org/pypi/random2";

https://github.com/strichter/random2/blob/master/CHANGES.rst
