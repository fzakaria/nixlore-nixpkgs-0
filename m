From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sourcey: init at 3.6.5
Date: Mon, 20 Apr 2026 08:45:58 +0000
Message-ID: <504862.rc3109365482@nixpkgs.nixlore.dev>
In-Reply-To: <504862.patch.54769f3399e8@nixpkgs.nixlore.dev>
References: <504862@nixpkgs.nixlore.dev> <504862.patch.54769f3399e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504862#discussion_r3109365482
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sourcey/package.nix b/pkgs/by-name/so/sourcey/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  npmDepsFetcherVersion = 2;
> +
> +  makeCacheWritable = true;
> +
> +  npmFlags = [ "--legacy-peer-deps" ];
> +
> +  dontNpmBuild = true;
> +  dontNpmPrune = true;

```suggestion
```
this [defaults to true](https://nixos.org/manual/nixpkgs/unstable/#npm-install-hook-dont-prune), and can be ommited
