From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.0.164 -> 1.0.180
Date: Sat, 20 Dec 2025 17:05:38 +0000
Message-ID: <472312.rc2637224752@nixpkgs.nixlore.dev>
In-Reply-To: <472312.rc2635634732@nixpkgs.nixlore.dev>
References: <472312@nixpkgs.nixlore.dev> <472312.rc2635634732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472312#discussion_r2637224752
X-GitHub-Login: delafthi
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

My bad, I must have deleted it when copying over the packaging fixes. Thanks, for catching that.
