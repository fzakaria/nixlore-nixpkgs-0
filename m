From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Wed, 13 Aug 2025 01:29:35 +0000
Message-ID: <433247.rc2271867504@nixpkgs.nixlore.dev>
In-Reply-To: <433247.r3113697055@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.r3113697055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2271867504
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -90,6 +90,7 @@
>    # and the input hdf5 used by most downstream packages,
>    # we set mpiSupport to false by default.
>    mpiSupport ? false,
> +  occtSupport ? true,
>    pythonSupport ? false,
>  
>    # passthru.tests

suggest: use withOcct instead, put withOcct right after pythonSupport
