From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiddl: init at 3.4.4
Date: Wed, 18 Nov 2026 10:03:45 +0000
Message-ID: <574197.rc4612101508@nixpkgs.nixlore.dev>
In-Reply-To: <574197.patch.ba9e28c3df2c@nixpkgs.nixlore.dev>
References: <574197@nixpkgs.nixlore.dev> <574197.patch.ba9e28c3df2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574197#discussion_r4612101508
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tiddl/package.nix b/pkgs/by-name/ti/tiddl/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    UV_PYTHON_DOWNLOADS = "never";
> +    UV_OFFLINE = "1";
> +  };
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +  passthru.updateScript = nix-update-script { };
> +

It would've also been great to run tests for this package. We try to do that whenever possible because it provides us with some confidence that the package functions at runtime, e.g. that we're not missing any runtime dependencies. See also the [Python contributing guidelines](https://nixos.org/manual/nixpkgs/unstable/#contributing-guidelines).
