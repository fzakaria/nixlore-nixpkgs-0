From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] finetune: init at 1.9.0
Date: Fri, 28 Aug 2026 00:02:05 +0000
Message-ID: <556056.rc3876785974@nixpkgs.nixlore.dev>
In-Reply-To: <556056.patch.c742ec70c849@nixpkgs.nixlore.dev>
References: <556056@nixpkgs.nixlore.dev> <556056.patch.c742ec70c849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556056#discussion_r3876785974
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/finetune/package.nix b/pkgs/by-name/fi/finetune/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  dontPatch = true;
> +  dontConfigure = true;
> +  dontBuild = true;
> +  dontFixup = true;

```suggestion
  strictDeps = true;
  __structuredAttrs = true;

```
Please do not blindly disable all phases unless they break something
