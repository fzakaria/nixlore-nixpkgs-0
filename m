From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdp8: init at 8.0.1
Date: Wed, 14 Jan 2026 07:14:34 +0000
Message-ID: <478994.rc2689238193@nixpkgs.nixlore.dev>
In-Reply-To: <478994.patch.c58872b0d35e@nixpkgs.nixlore.dev>
References: <478994@nixpkgs.nixlore.dev> <478994.patch.c58872b0d35e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478994#discussion_r2689238193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdp8/package.nix b/pkgs/by-name/cd/cdp8/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  };
> +
> +  patches = [
> +    # Remove mentions of incompatible -stdlib
> +    ./clear-stdlib-for-use-with-gcc.patch
> +  ];
> +
> +  # Build errors in many progrems when format hardening is enabled:

```suggestion
  # Build errors in many files when format hardening is enabled:
```
