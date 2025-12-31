From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rendercanvas: 2.5.1 -> 2.5.2
Date: Wed, 31 Dec 2025 19:22:49 +0000
Message-ID: <475233.rc2655801225@nixpkgs.nixlore.dev>
In-Reply-To: <475233.patch.736236ab0989@nixpkgs.nixlore.dev>
References: <475233@nixpkgs.nixlore.dev> <475233.patch.736236ab0989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475233#discussion_r2655801225
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wgpu-py/default.nix b/pkgs/development/python-modules/wgpu-py/default.nix
> @@ -124,12 +126,18 @@ buildPythonPackage rec {
>    # as there is no "script" to wrap.
>    doCheck = stdenv.hostPlatform.isDarwin;
>  
> +  # pytestFlags = [ "--timeout=30" ];

@GaetanLepage should we remove this?
