From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: 0.11.0 -> 0.11.2
Date: Sat, 22 Nov 2025 20:51:25 +0000
Message-ID: <463032.rc2553348539@nixpkgs.nixlore.dev>
In-Reply-To: <463032.rc2553289695@nixpkgs.nixlore.dev>
References: <463032@nixpkgs.nixlore.dev> <463032.rc2553289695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463032#discussion_r2553348539
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -145,6 +149,15 @@ let
>      '';
>    };
>  
> +  # https://github.com/vllm-project/vllm/blob/v${version}/cmake/external_projects/qutlass.cmake
> +  qutlass = fetchFromGitHub {

I thought too, but it doesn't seem to need any additional dependencies, so I didn't wrap it in `stdenv.mkDerivation`.
