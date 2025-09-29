From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.fabricmanager: deprecate phases
Date: Mon, 29 Sep 2025 22:45:06 +0000
Message-ID: <435076.rc2389428059@nixpkgs.nixlore.dev>
In-Reply-To: <435076.rc2293274348@nixpkgs.nixlore.dev>
References: <435076@nixpkgs.nixlore.dev> <435076.rc2293274348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435076#discussion_r2389428059
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
> @@ -26,11 +26,6 @@ stdenv.mkDerivation rec {
>      inherit sha256;
>    };
>  
> -  phases = [

does not seem like it to me, because without them, it was more then a full year. they were removed by me in #269080 and readded in #363367
