From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch-c-dlpack-ext: init at 0.1.9
Date: Wed, 01 Apr 2026 14:12:39 +0000
Message-ID: <505633.rc3022376554@nixpkgs.nixlore.dev>
In-Reply-To: <505633.rc3020585548@nixpkgs.nixlore.dev>
References: <505633@nixpkgs.nixlore.dev> <505633.rc3020585548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505633#discussion_r3022376554
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch-c-dlpack-ext/default.nix b/pkgs/development/python-modules/torch-c-dlpack-ext/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  # dependencies
> +  torch,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "torch-c-dlpack-ext";
> +  inherit (apache-tvm-ffi) version src;

I've seen that. My guess is that they simply forgot to push it.
