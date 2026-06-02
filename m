From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cuda-tile: init at 1.4.0
Date: Tue, 02 Jun 2026 02:41:16 +0000
Message-ID: <526920.rc3338324419@nixpkgs.nixlore.dev>
In-Reply-To: <526920.patch.75a2495a8ef6@nixpkgs.nixlore.dev>
References: <526920@nixpkgs.nixlore.dev> <526920.patch.75a2495a8ef6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526920#discussion_r3338324419
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cuda-tile/default.nix b/pkgs/development/python-modules/cuda-tile/default.nix
> @@ -0,0 +1,129 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-R5V69nJLQ3/1995ezH1/WuueA6cm1vhKZdOECqbwPbU=";
> +  };
> +
> +  patches = [
> +    # ./link-libc.patch
> +  ];
> +

```suggestion
```
