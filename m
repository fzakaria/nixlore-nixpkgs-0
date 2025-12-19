From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.0.164 -> 1.0.180
Date: Fri, 19 Dec 2025 16:32:50 +0000
Message-ID: <472312.rc2635634732@nixpkgs.nixlore.dev>
In-Reply-To: <472312.patch.52dc1c701168@nixpkgs.nixlore.dev>
References: <472312@nixpkgs.nixlore.dev> <472312.patch.52dc1c701168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472312#discussion_r2635634732
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -179,27 +184,23 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>    '';
>  
>    passthru = {
> -    tests.version = testers.testVersion {
> -      package = finalAttrs.finalPackage;
> -      command = "HOME=$(mktemp -d) opencode --version";
> -      inherit (finalAttrs) version;
> -    };

Why removing `tests.version`?
