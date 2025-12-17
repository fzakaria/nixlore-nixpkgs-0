From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homerow: init at 1.5.3
Date: Wed, 17 Dec 2025 06:40:30 +0000
Message-ID: <470905.rc2625792627@nixpkgs.nixlore.dev>
In-Reply-To: <470905.patch.29323bebce97@nixpkgs.nixlore.dev>
References: <470905@nixpkgs.nixlore.dev> <470905.patch.29323bebce97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470905#discussion_r2625792627
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homerow/package.nix b/pkgs/by-name/ho/homerow/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    extension = "zip";
> +    name = "Homerow.app";
> +    url = "https://builds.homerow.app/v${finalAttrs.version}/Homerow.zip";
> +    hash = "sha256-/Zp62UOvjnj+sN8VTpGC9EZ5cLsjOe/A5ZZkJAx/5Xc=";
> +  };
> +
> +  dontConfigure = true;
> +  dontBuild = true;

```suggestion
```
not necessary, there's no build scripts/manifests in the source anyway
