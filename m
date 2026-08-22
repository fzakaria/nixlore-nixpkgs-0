From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flakeguard: init at 0.2.0
Date: Sat, 22 Aug 2026 19:34:09 +0000
Message-ID: <555350.rc3836842446@nixpkgs.nixlore.dev>
In-Reply-To: <555350.patch.af016db52c08@nixpkgs.nixlore.dev>
References: <555350@nixpkgs.nixlore.dev> <555350.patch.af016db52c08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555350#discussion_r3836842446
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flakeguard/package.nix b/pkgs/by-name/fl/flakeguard/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-AjVWBJz6MFldg5XHlUqGLlslSR5N75UKckmy9FySTSE=";
> +  };
> +
> +  vendorHash = null;
> +
> +  __structuredAttrs = true;
> +

```suggestion

  __darwinAllowLocalNetworking = true;

```
This *might* fix your failing test on MacOS.
