From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deepspeed: init at 0.19.2
Date: Sun, 19 Jul 2026 09:17:42 +0000
Message-ID: <541806.rc3610277300@nixpkgs.nixlore.dev>
In-Reply-To: <541806.rc3608765033@nixpkgs.nixlore.dev>
References: <541806@nixpkgs.nixlore.dev> <541806.rc3608765033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541806#discussion_r3610277300
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepspeed/default.nix b/pkgs/development/python-modules/deepspeed/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +  cudaPackages,
> +  symlinkJoin,
> +}:
> +
> +let
> +  cudaVersion = cudaPackages.cudaMajorMinorVersion;
> +
> +  # torch exposes cudaCapabilities / cudaSupport as passthru attrs

thanks, suggestion applied :)
