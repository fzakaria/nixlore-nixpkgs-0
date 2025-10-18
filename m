From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] helix-health: init at 1.0.3
Date: Sat, 18 Oct 2025 15:13:28 +0000
Message-ID: <453245.rc2442460292@nixpkgs.nixlore.dev>
In-Reply-To: <453245.patch.073b8f189edd@nixpkgs.nixlore.dev>
References: <453245@nixpkgs.nixlore.dev> <453245.patch.073b8f189edd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453245#discussion_r2442460292
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix-health/package.nix b/pkgs/by-name/he/helix-health/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    buildGoModule,
> +    fetchFromGitHub,
> +    makeWrapper,
> +    helix,
> +    go_1_25,
> +  }:
> +
> +  (buildGoModule.override { go = go_1_25; }) rec {

Instead of using recursion via `rec` you can use `finalAttrs`
