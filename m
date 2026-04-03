From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nsight_compute: include necessary files
Date: Fri, 03 Apr 2026 01:55:27 +0000
Message-ID: <504109.rc3031095529@nixpkgs.nixlore.dev>
In-Reply-To: <504109.rc3025070890@nixpkgs.nixlore.dev>
References: <504109@nixpkgs.nixlore.dev> <504109.rc3025070890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504109#discussion_r3031095529
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/nsight_compute.nix b/pkgs/development/cuda-modules/packages/nsight_compute.nix
> @@ -87,18 +87,19 @@ buildRedist (
>      postInstall = ''
>        moveToOutput 'ncu' "''${!outputBin}/bin"
>        moveToOutput 'ncu-ui' "''${!outputBin}/bin"
> -      moveToOutput 'host/${archDir}' "''${!outputBin}/bin"
> -      moveToOutput 'target/${archDir}' "''${!outputBin}/bin"
> +      moveToOutput 'host' "''${!outputBin}/bin"
> +      moveToOutput 'target' "''${!outputBin}/bin"
> +      moveToOutput 'sections' "''${!outputBin}/bin"

Was the previous pattern just wrong, or did it change with one of the updates?
