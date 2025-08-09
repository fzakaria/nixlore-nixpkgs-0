From: "utopiatopia" <utopiatopia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cemu-ti: platform changes
Date: Sat, 09 Aug 2025 21:50:57 +0000
Message-ID: <432217.rc2264997449@nixpkgs.nixlore.dev>
In-Reply-To: <432217.rc2264687563@nixpkgs.nixlore.dev>
References: <432217@nixpkgs.nixlore.dev> <432217.rc2264687563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432217#discussion_r2264997449
X-GitHub-Login: utopiatopia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/cemu-ti/default.nix b/pkgs/applications/science/math/cemu-ti/default.nix
> @@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
>        "x86_64-linux"
>        "x86_64-darwin"
>        "aarch64-linux"
> +      "aarch64-darwin"

1. I didn't know it existed (I'm not a nixpkgs expert)

2. I'm a little hesitant to allow a platform that I (or someone else) can't test, given that there was an issue with `x86_64-linux` that I couldn't replicate on `aarch64-linux` (#357141). Additionally, the project doesn't provide builds for non-Linux/Darwin systems.
