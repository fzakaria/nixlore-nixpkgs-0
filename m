From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-authentication-service.tests: add to passthru.tests
Date: Thu, 23 Jul 2026 09:08:57 +0000
Message-ID: <541823.rc3636884926@nixpkgs.nixlore.dev>
In-Reply-To: <541823.rc3582075672@nixpkgs.nixlore.dev>
References: <541823@nixpkgs.nixlore.dev> <541823.rc3582075672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541823#discussion_r3636884926
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-authentication-service/package.nix b/pkgs/by-name/ma/matrix-authentication-service/package.nix
> @@ -93,20 +93,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -  passthru.updateScript = nix-update-script {
> -    extraArgs = [
> -      # avoid unstable pre‐releases
> -      "--version-regex"
> -      "^v([0-9.]+)$"
> -    ];
> +  passthru = {
> +    tests = nixosTests.matrix-authentication-service;

Fixed
