From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsoff: init at 0.1.5
Date: Sun, 23 Aug 2026 09:03:09 +0000
Message-ID: <554619.rc3838131754@nixpkgs.nixlore.dev>
In-Reply-To: <554619.patch.91630a0ac89d@nixpkgs.nixlore.dev>
References: <554619@nixpkgs.nixlore.dev> <554619.patch.91630a0ac89d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554619#discussion_r3838131754
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsoff/package.nix b/pkgs/by-name/ls/lsoff/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-ZhckDheORnoKz2468jUu1J4bAvY9yA8opUFn84alguA=";
> +  };
> +
> +  vendorHash = "sha256-IQJQwWWL7fRbfA+u92yv7oV5LYuhu8BW4DGTlHHwXs4=";
> +
> +  ldflags = [ "-s" ];
> +

```suggestion

  __darwinAllowLocalNetworking = true;

```
that should fix the tests I hope
