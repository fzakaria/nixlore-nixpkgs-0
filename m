From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trailbase: 0.32.2 -> 0.35.7; fix version & build lib from src
Date: Tue, 10 Nov 2026 07:16:37 +0000
Message-ID: <568299.rc4522105516@nixpkgs.nixlore.dev>
In-Reply-To: <568299.rc4145241358@nixpkgs.nixlore.dev>
References: <568299@nixpkgs.nixlore.dev> <568299.rc4145241358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568299#discussion_r4522105516
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trailbase/default.nix b/pkgs/development/python-modules/trailbase/default.nix
> @@ -69,17 +56,24 @@ buildPythonPackage (finalAttrs: {
>  
>    pythonImportsCheck = [ "trailbase" ];
>  
> -  passthru.updateScript = nix-update-script { };
> +  # nixpkgs-update: no auto update
> +  #  (automatically sycned with trailbase package)

Please mark this thread as resolved.
