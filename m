From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rendercanvas: 2.5.1 -> 2.5.2
Date: Thu, 01 Jan 2026 11:35:32 +0000
Message-ID: <475233.rc2656294818@nixpkgs.nixlore.dev>
In-Reply-To: <475233.rc2655801225@nixpkgs.nixlore.dev>
References: <475233@nixpkgs.nixlore.dev> <475233.rc2655801225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475233#discussion_r2656294818
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wgpu-py/default.nix b/pkgs/development/python-modules/wgpu-py/default.nix
> @@ -124,12 +126,18 @@ buildPythonPackage rec {
>    # as there is no "script" to wrap.
>    doCheck = stdenv.hostPlatform.isDarwin;
>  
> +  # pytestFlags = [ "--timeout=30" ];

Indeed, I forgot to push...
