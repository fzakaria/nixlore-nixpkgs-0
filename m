From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.144.0 -> 1.145.0
Date: Sun, 18 Jan 2026 17:38:12 +0000
Message-ID: <479773.rc2702593277@nixpkgs.nixlore.dev>
In-Reply-To: <479773.patch.afbcf8cbcc84@nixpkgs.nixlore.dev>
References: <479773@nixpkgs.nixlore.dev> <479773.patch.afbcf8cbcc84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479773#discussion_r2702593277
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix b/pkgs/by-name/ma/matrix-synapse-unwrapped/package.nix
> @@ -80,8 +78,11 @@ python3Packages.buildPythonApplication rec {
>        pydantic
>        pymacaroons
>        pyopenssl
> +      pyparsing
> +      pyrsistent
>        pyyaml
>        service-identity
> +      setuptools-rust

Why's it moved to dependencies? This is breaking the build of plugins.
