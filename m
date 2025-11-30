From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woodpecker-{agent,cli,server}: build from source
Date: Sun, 30 Nov 2025 23:04:46 +0000
Message-ID: <465460.rc2575116491@nixpkgs.nixlore.dev>
In-Reply-To: <465460.rc2568225754@nixpkgs.nixlore.dev>
References: <465460@nixpkgs.nixlore.dev> <465460.rc2568225754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465460#discussion_r2575116491
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/woodpecker/server.nix b/pkgs/development/tools/continuous-integration/woodpecker/server.nix
> @@ -1,6 +1,21 @@
> [...]
> +  callPackage,
> +  nodejs,
> +  pnpm,
> +}:
>  let
>    common = callPackage ./common.nix { };
> +
> +  nodeModulesHash = "sha256-34N20FvgBbJAa28u56ZrYrT16J/+8OPuIm1O7EYGVc0=";

done
