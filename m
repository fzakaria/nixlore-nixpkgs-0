From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] losange: init at 0.10.1
Date: Wed, 03 Jun 2026 22:18:41 +0000
Message-ID: <526191.rc3352258295@nixpkgs.nixlore.dev>
In-Reply-To: <526191.patch.8b0c0e7afe0d@nixpkgs.nixlore.dev>
References: <526191@nixpkgs.nixlore.dev> <526191.patch.8b0c0e7afe0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526191#discussion_r3352258295
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losange/package.nix b/pkgs/by-name/lo/losange/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    libepoxy
> +    openssl
> +  ];
> +
> +  nativeBuildInputs = [
> +    glib
> +    wrapGAppsHook4
> +    makeWrapper

```suggestion
    makeBinaryWrapper
```

See https://nixos.org/manual/nixpkgs/unstable/#fun-makeWrapper:

> Using the `makeBinaryWrapper` implementation is usually preferred, as it creates a tiny `compiled` wrapper executable, that can be used as a shebang interpreter.
