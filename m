From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-wakatime-ls: init at 0.1.10
Date: Mon, 08 Jun 2026 17:17:05 +0000
Message-ID: <512098.rc3375081878@nixpkgs.nixlore.dev>
In-Reply-To: <512098.patch.c0993dedbbd3@nixpkgs.nixlore.dev>
References: <512098@nixpkgs.nixlore.dev> <512098.patch.c0993dedbbd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512098#discussion_r3375081878
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-wakatime-ls/package.nix b/pkgs/by-name/ze/zed-wakatime-ls/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    owner = "wakatime";
> +    repo = "zed-wakatime";
> +    rev = "v${version}";
> +    hash = "sha256-Jmm+eRHMNBkc6ZzadvkWrfsb+bwEBNM0fnXU4dJ0NgE=";
> +  };
> +
> +  buildAndTestSubdir = "wakatime-ls";
> +  doCheck = false; # No tests exist

```suggestion
```
Even if it doesn't have test, `doCheck` isn't problematic. You can just remove it as it is true by default.
