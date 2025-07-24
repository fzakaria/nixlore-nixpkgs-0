From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] rocmPackages: 6.3.3 -> 6.4.x
Date: Thu, 24 Jul 2025 02:14:26 +0000
Message-ID: <427942.rc2227158686@nixpkgs.nixlore.dev>
In-Reply-To: <427942.rc2227155666@nixpkgs.nixlore.dev>
References: <427942@nixpkgs.nixlore.dev> <427942.rc2227155666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427942#discussion_r2227158686
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/aotriton/default.nix b/pkgs/development/rocm-modules/6/aotriton/default.nix
> @@ -75,19 +75,18 @@ stdenv.mkDerivation (
>      env.ROCM_PATH = "${clr}";
>      requiredSystemFeatures = [ "big-parallel" ];
>  
> -    outputs =

`nix fmt` fixed it up, idk why nixfmt-rfc-style doesn't match nixpkgs any more? is this a temporary situation?
