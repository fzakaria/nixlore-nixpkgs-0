From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.fff-nvim: init at 0-unstable-2025-10-18
Date: Sun, 19 Oct 2025 14:03:08 +0000
Message-ID: <453501.rc2443328452@nixpkgs.nixlore.dev>
In-Reply-To: <453501.patch.07c4866d6d24@nixpkgs.nixlore.dev>
References: <453501@nixpkgs.nixlore.dev> <453501.patch.07c4866d6d24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453501#discussion_r2443328452
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +        --replace-fail "#![feature(avx512_target_feature)]" ""
> +    '';
> +
> +    cargoHash = "sha256-ZZt4BlMgRik4LH92F5cgS84WI1Jeuw68jP+y1+QXfDE=";
> +
> +    nativeBuildInputs = [
> +      pkg-config
> +      pkgs.perl

quibble:


```suggestion
      perl
```
