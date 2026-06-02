From: "AdrielVelazquez" <AdrielVelazquez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antigravity-cli: clean up derivation and updateScript
Date: Tue, 02 Jun 2026 12:05:20 +0000
Message-ID: <527053.rc3341016003@nixpkgs.nixlore.dev>
In-Reply-To: <527053.patch.f09d7b7c24cc@nixpkgs.nixlore.dev>
References: <527053@nixpkgs.nixlore.dev> <527053.patch.f09d7b7c24cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527053#discussion_r3341016003
X-GitHub-Login: AdrielVelazquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
> @@ -1,58 +1,55 @@
> [...]
> +  sourceRoot = ".";
>  
> -  dontBuild = true;
>    dontConfigure = true;
> +  dontStrip = true;
> +  dontBuild = true;
> +
> +  doCheck = true;

I don't think you need doCheck since you're not building anything.
