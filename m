From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.angr: 9.2.193 -> 9.2.197
Date: Fri, 01 May 2026 20:01:32 +0000
Message-ID: <487341.rc3174950119@nixpkgs.nixlore.dev>
In-Reply-To: <487341.patch.5ee8361fb645@nixpkgs.nixlore.dev>
References: <487341@nixpkgs.nixlore.dev> <487341.patch.5ee8361fb645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487341#discussion_r3174950119
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/angr/default.nix b/pkgs/development/python-modules/angr/default.nix
> @@ -79,33 +101,66 @@ buildPythonPackage rec {
> [...]
> +    '';
> +
> +  enabledTestPaths = [ "source/tests" ];
> +
>    meta = {
>      description = "Powerful and user-friendly binary analysis platform";
>      homepage = "https://angr.io/";
> +    changelog = "https://github.com/theopolis/uefi-firmware-parser/releases/tag/${src.tag}";

This doesn't look right...
