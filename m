From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: improve accuracy of moveToOutput
Date: Fri, 25 Jul 2025 15:18:53 +0000
Message-ID: <428317.rc2231401161@nixpkgs.nixlore.dev>
In-Reply-To: <428317.patch.179b0cfef150@nixpkgs.nixlore.dev>
References: <428317@nixpkgs.nixlore.dev> <428317.patch.179b0cfef150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428317#discussion_r2231401161
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
> @@ -241,14 +239,13 @@ stdenv.mkDerivation (finalAttrs: {
>          ))
>          (lib.concatStringsSep "\n")
>        ]}
> -      # A symlink to $\{lib.getDev pmix}/bin/pmixcc upstreeam puts here as well
> -      # from some reason.
> -      moveToOutput "bin/pcc" "''${!outputDev}"

Have you explained this removal?
