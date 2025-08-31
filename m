From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.pysam: 0.22.1-unstable-2024-10-30 -> 0.23.3
Date: Sun, 31 Aug 2025 21:02:34 +0000
Message-ID: <438849.rc2312626827@nixpkgs.nixlore.dev>
In-Reply-To: <438849.patch.8500e52278ab@nixpkgs.nixlore.dev>
References: <438849@nixpkgs.nixlore.dev> <438849.patch.8500e52278ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438849#discussion_r2312626827
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysam/default.nix b/pkgs/development/python-modules/pysam/default.nix
> @@ -73,11 +76,13 @@ buildPythonPackage {
>      "pysam.libchtslib"
>      "pysam.libcutils"
>      "pysam.libcvcf"
> +    "pysam.libcsamtools"
>    ];

```suggestion

passthru.updateScript = nix-update-script { };

```
