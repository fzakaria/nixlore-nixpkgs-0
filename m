From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fixed nv-fabricmanager Build Phases
Date: Sat, 21 Feb 2026 17:15:20 +0000
Message-ID: <487858.rc2836373918@nixpkgs.nixlore.dev>
In-Reply-To: <487858.rc2807657107@nixpkgs.nixlore.dev>
References: <487858@nixpkgs.nixlore.dev> <487858.rc2807657107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487858#discussion_r2836373918
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix b/pkgs/os-specific/linux/nvidia-x11/fabricmanager.nix
> @@ -17,6 +17,11 @@ let
>  in
>  
>  stdenv.mkDerivation rec {
> +  phases = [
> +    "unpackPhase"
> +    "installPhase"
> +  ];

> If there's an easier way to test building stuff like this, let me know if possible. It would be much appreciated :)

Could you `git pull` the latest `nixpkgs` master branch and tell me exactly which `nix` command you ran?
