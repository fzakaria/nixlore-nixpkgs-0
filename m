From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch-c-dlpack-ext: init at 0.1.9
Date: Wed, 01 Apr 2026 08:27:28 +0000
Message-ID: <505633.rc3020585548@nixpkgs.nixlore.dev>
In-Reply-To: <505633.patch.0bf562b00cd8@nixpkgs.nixlore.dev>
References: <505633@nixpkgs.nixlore.dev> <505633.patch.0bf562b00cd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505633#discussion_r3020585548
X-GitHub-Login: kirillrdy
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

any idea why on pypi torch-c-dlpack-ext 0.1.5 but apache-tvm-ffi 0.1.9 ?
