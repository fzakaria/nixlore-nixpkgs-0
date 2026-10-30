From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beamPackages.livebook: 0.19.9 -> 0.19.10
Date: Fri, 30 Oct 2026 20:05:49 +0000
Message-ID: <581107.rc4427998758@nixpkgs.nixlore.dev>
In-Reply-To: <581107.rc4427965168@nixpkgs.nixlore.dev>
References: <581107@nixpkgs.nixlore.dev> <581107.rc4427965168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581107#discussion_r4427998758
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/livebook/default.nix b/pkgs/development/beam-modules/livebook/default.nix
> @@ -115,7 +115,7 @@ beamPackages.mixRelease rec {
>    doInstallCheck = true;
>  
>    passthru = {
> -    updateScript = nix-update-script { };
> +    updateScript = nix-update-script { extraArgs = [ "--subpackage=node_modules" ]; };
>      tests = {
>        livebook-service = nixosTests.livebook-service;

I must be missing something. What are you suggesting?
