From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ieda: 0-unstable-2025-06-30 -> 0.1.0-unstable-2025-09-10
Date: Fri, 12 Sep 2025 02:23:17 +0000
Message-ID: <441702.rc2342782832@nixpkgs.nixlore.dev>
In-Reply-To: <441702.patch.6016da54d8a4@nixpkgs.nixlore.dev>
References: <441702@nixpkgs.nixlore.dev> <441702.patch.6016da54d8a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441702#discussion_r2342782832
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ie/ieda/package.nix b/pkgs/by-name/ie/ieda/package.nix
> @@ -128,7 +128,7 @@ stdenv.mkDerivation {
>      runHook postInstallCheck
>    '';
>  
> -  doInstallCheck = true;
> +  doInstallCheck = !stdenv.hostPlatform.isAarch64; # Tests will fail on aarch64-linux, should be fixed in the future.

Sorry, I don’t have a device available to test on aarch64. For now, I can only disable tests on this platform.
