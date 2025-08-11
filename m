From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freecad: 1.0.1 -> 1.0.2
Date: Mon, 11 Aug 2025 09:46:16 +0000
Message-ID: <431206.rc2266180079@nixpkgs.nixlore.dev>
In-Reply-To: <431206.patch.c7e08edcf076@nixpkgs.nixlore.dev>
References: <431206@nixpkgs.nixlore.dev> <431206.patch.c7e08edcf076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431206#discussion_r2266180079
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -23,6 +23,7 @@
>    pkg-config,
>    python3Packages,
>    spaceNavSupport ? stdenv.hostPlatform.isLinux,
> +  smeshSupport ? false, # segfaults at runtime, disabled for now

I tried the result/bin/freecad built with FEM/smeshSupport, generate mesh via gmsh, i have not seem segfaults at runtime.
