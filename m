From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e-invoice-eu: init at 2.2.0
Date: Tue, 13 Jan 2026 16:49:51 +0000
Message-ID: <479659.rc2687249838@nixpkgs.nixlore.dev>
In-Reply-To: <479659.patch.3f4812c6f057@nixpkgs.nixlore.dev>
References: <479659@nixpkgs.nixlore.dev> <479659.patch.3f4812c6f057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479659#discussion_r2687249838
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e-/e-invoice-eu/package.nix b/pkgs/by-name/e-/e-invoice-eu/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +    makeWrapper ${lib.getExe nodejs} $out/bin/e-invoice-eu \
> +      --add-flags $out/lib/node_modules/cli/dist/index.js
> +
> +    runHook postInstall
> +  '';
> +
> +  doInstallCheck = true;

This doesn't do anything, does it?
