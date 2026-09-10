From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graff: init at 0.0.298
Date: Thu, 10 Sep 2026 22:59:42 +0000
Message-ID: <557885.rc3984237916@nixpkgs.nixlore.dev>
In-Reply-To: <557885.patch.af5d811be998@nixpkgs.nixlore.dev>
References: <557885@nixpkgs.nixlore.dev> <557885.patch.af5d811be998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557885#discussion_r3984237916
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graff/package.nix b/pkgs/by-name/gr/graff/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  src = fetchurl (manifest.assets.${stdenv.hostPlatform.system});
> +
> +  dontPatch = true;
> +  dontConfigure = true;
> +  dontBuild = true;
> +

```suggestion
```
or do they break something?
