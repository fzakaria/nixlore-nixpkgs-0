From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubyz: init at 0.4.2
Date: Fri, 20 Feb 2026 21:22:51 +0000
Message-ID: <455683.rc2835149450@nixpkgs.nixlore.dev>
In-Reply-To: <455683.patch.d339134533ab@nixpkgs.nixlore.dev>
References: <455683@nixpkgs.nixlore.dev> <455683.patch.d339134533ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455683#discussion_r2835149450
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cubyz/libs.nix b/pkgs/by-name/cu/cubyz/libs.nix
> @@ -0,0 +1,69 @@
> [...]
> +      (zig.override {
> +        llvmPackages = llvmPackages;
> +      }).overrideAttrs
> +      (oldAttrs: {
> +        version = "0.16.0";
> +        src = fetchgit {
> +          url = "https://codeberg.org/ziglang/zig";
> +          rev = "d3e20e71be8d94b8c0534d2cb57a1a27c451db9f";

Could you add a comment clarifying where this revision comes from?
