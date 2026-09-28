From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.reuse: use finalAttrs
Date: Mon, 28 Sep 2026 17:32:24 +0000
Message-ID: <567889.rc4125179136@nixpkgs.nixlore.dev>
In-Reply-To: <567889.rc4124988425@nixpkgs.nixlore.dev>
References: <567889@nixpkgs.nixlore.dev> <567889.rc4124988425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567889#discussion_r4125179136
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reuse/default.nix b/pkgs/development/python-modules/reuse/default.nix
> @@ -82,10 +84,12 @@ buildPythonPackage rec {
>  
>    pythonImportsCheck = [ "reuse" ];
>  
> +  passthru.updateScript = nix-update-script { };

Right, good catch. Fixed!
