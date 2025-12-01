From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild: remove
Date: Mon, 01 Dec 2025 19:36:26 +0000
Message-ID: <466809.rc2578365182@nixpkgs.nixlore.dev>
In-Reply-To: <466809.patch.283a928da113@nixpkgs.nixlore.dev>
References: <466809@nixpkgs.nixlore.dev> <466809.patch.283a928da113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466809#discussion_r2578365182
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-rebuild-target-host.nix b/nixos/tests/nixos-rebuild-target-host.nix
> @@ -26,20 +21,15 @@
> [...]
> -        environment.systemPackages = [ pkgs.passh ];
> -
>          system.includeBuildDependencies = true;
>  
>          virtualisation = {
>            cores = 2;
> -          memorySize = 2048;
> +          memorySize = 3072;

Increasing the memory size here seems to increase the reliability of this test.
