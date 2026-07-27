From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.crawl4ai: init at 0.9.0
Date: Mon, 27 Jul 2026 04:07:41 +0000
Message-ID: <538059.rc3654330556@nixpkgs.nixlore.dev>
In-Reply-To: <538059.patch.2fa7554065de@nixpkgs.nixlore.dev>
References: <538059@nixpkgs.nixlore.dev> <538059.patch.2fa7554065de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538059#discussion_r3654330556
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crawl4ai/default.nix b/pkgs/development/python-modules/crawl4ai/default.nix
> @@ -0,0 +1,269 @@
> [...]
> +  };
> +
> +  pythonRelaxDeps = [
> +    "lxml"
> +    "snowballstemmer"
> +  ];
> +
> +  pythonRemoveDeps = [ "patchright" ];

```suggestion
```
Maybe you should have realized that you didn't actually package patchright.
