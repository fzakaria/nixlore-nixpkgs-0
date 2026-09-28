From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.reuse: use finalAttrs
Date: Mon, 28 Sep 2026 17:11:18 +0000
Message-ID: <567889.rc4124988425@nixpkgs.nixlore.dev>
In-Reply-To: <567889.patch.b3d908c1ec81@nixpkgs.nixlore.dev>
References: <567889@nixpkgs.nixlore.dev> <567889.patch.b3d908c1ec81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567889#discussion_r4124988425
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reuse/default.nix b/pkgs/development/python-modules/reuse/default.nix
> @@ -82,10 +84,12 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "reuse" ];
>  
> +  passthru.updateScript = nix-update-script { };

that's the default for python packages.
