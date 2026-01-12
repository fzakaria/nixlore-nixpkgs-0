From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nylon-wg: init
Date: Mon, 12 Jan 2026 13:49:14 +0000
Message-ID: <454600.rc2682357316@nixpkgs.nixlore.dev>
In-Reply-To: <454600.patch.dfa76d89eb18@nixpkgs.nixlore.dev>
References: <454600@nixpkgs.nixlore.dev> <454600.patch.dfa76d89eb18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454600#discussion_r2682357316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nylon-wg.nix b/nixos/modules/services/networking/nylon-wg.nix
> @@ -0,0 +1,129 @@
> [...]
> +
> +      serviceConfig =
> +        let
> +          sh = lib.getExe' pkgs.bash "sh";
> +          cat = lib.getExe' pkgs.coreutils "cat";
> +          echo = lib.getExe' pkgs.coreutils "echo";
> +          rm = lib.getExe' pkgs.coreutils "rm";
> +          nylon-wg = lib.getExe pkgs.nylon-wg;

Please add a package option for nylon-wg
