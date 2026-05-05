From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: run tests only for linux platform
Date: Tue, 05 May 2026 09:22:45 +0000
Message-ID: <515335.rc3187331474@nixpkgs.nixlore.dev>
In-Reply-To: <515335.rc3177839719@nixpkgs.nixlore.dev>
References: <515335@nixpkgs.nixlore.dev> <515335.rc3177839719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515335#discussion_r3187331474
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -813,7 +813,7 @@ in
>    jool = import ./jool.nix { inherit pkgs runTest; };
>    jotta-cli = runTest ./jotta-cli.nix;
>    k3s = import ./rancher {
> -    inherit pkgs runTest;
> +    inherit pkgs runTestOn;
>      inherit (pkgs) lib;
>      rancherDistro = "k3s";
>    };

Thanks, makes sense!
