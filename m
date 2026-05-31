From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flightcore: init at 3.2.2
Date: Sun, 31 May 2026 15:21:02 +0000
Message-ID: <506992.rc3330453418@nixpkgs.nixlore.dev>
In-Reply-To: <506992.patch.957bc4efe132@nixpkgs.nixlore.dev>
References: <506992@nixpkgs.nixlore.dev> <506992.patch.957bc4efe132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506992#discussion_r3330453418
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flightcore/package.nix b/pkgs/by-name/fl/flightcore/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +  };
> +
> +  frontend = buildNpmPackage {
> +    pname = "${finalAttrs.pname}-frontend";
> +    inherit (finalAttrs) version src;
> +    sourceRoot = "source/src-vue";
> +
> +    # `source/src-vue/package.json`

```suggestion
    # package.json in the src-vue/ subdirectory
```

The source directory is from nixpkgs
