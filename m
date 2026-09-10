From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpm{,-unwrapped}: init at 2026.7
Date: Thu, 10 Sep 2026 13:31:22 +0000
Message-ID: <558921.rc3979580960@nixpkgs.nixlore.dev>
In-Reply-To: <558921.patch.6c988b73c41b@nixpkgs.nixlore.dev>
References: <558921@nixpkgs.nixlore.dev> <558921.patch.6c988b73c41b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558921#discussion_r3979580960
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm-unwrapped/package.nix b/pkgs/by-name/mp/mpm-unwrapped/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +      inherit (source) hash;
> +    };
> +
> +  dontUnpack = true;
> +  dontPatch = true;
> +  dontConfigure = true;
> +  dontBuild = true;
> +  dontFixup = true;

```suggestion
  dontUnpack = true;
```
Do they break something? if not, please let them at their default
