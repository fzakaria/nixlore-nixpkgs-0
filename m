From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cosmic: migrate from gnome-keyring to oo7
Date: Thu, 09 Jul 2026 04:34:39 +0000
Message-ID: <539810.rc3548906786@nixpkgs.nixlore.dev>
In-Reply-To: <539810.r4659762450@nixpkgs.nixlore.dev>
References: <539810@nixpkgs.nixlore.dev> <539810.r4659762450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539810#discussion_r3548906786
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oo/oo7-pam/package.nix b/pkgs/by-name/oo/oo7-pam/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pname = "oo7-pam";
> +  inherit (oo7) version src cargoDeps;
> +
> +  sourceRoot = "${finalAttrs.src.name}/pam";
> +  cargoRoot = "../";
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;

Could maybe possibly be worth adding


```suggestion
  __structuredAttrs = true;
  separateDebugInfo = true;
```
