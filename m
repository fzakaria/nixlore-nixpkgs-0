From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.fabricmanager: deprecate phases
Date: Fri, 22 Aug 2025 09:57:50 +0000
Message-ID: <435076.rc2293274348@nixpkgs.nixlore.dev>
In-Reply-To: <435076.patch.a4aa79d13fda@nixpkgs.nixlore.dev>
References: <435076@nixpkgs.nixlore.dev> <435076.patch.a4aa79d13fda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435076#discussion_r2293274348
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
> @@ -26,11 +26,6 @@ stdenv.mkDerivation rec {
>      inherit sha256;
>    };
>  
> -  phases = [

@edwtjo do we need to disable fixupPhase or so here?
