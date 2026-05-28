From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] zellijPlugins: add more plugins
Date: Thu, 28 May 2026 21:05:22 +0000
Message-ID: <524984.rc3320652396@nixpkgs.nixlore.dev>
In-Reply-To: <524984.rc3319079657@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev> <524984.rc3319079657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984#discussion_r3320652396
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zellij/plugins/rust/zj-docker.nix b/pkgs/by-name/ze/zellij/plugins/rust/zj-docker.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "zj-docker";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-xuypRhYDXAvYgvCusxa+ut8ITIuZxYkUa3fdu1eLSdA=";
> +  };
> +
> +  cargoHash = "sha256-xqm+qKEIg+agrqx+5OtEnHotwCcDMCoJ2f33syfBKek=";
> +
> +  # NOTE: this actually depends on docker CLI, but user may want to use podman

Yeah I agree. Once again, I think you should only add plugins that you use (for testing and $$$ purposes. Again, rust packages are expensive to build!)

We can incrementally add more over time. As you've demonstrated here, it is pretty trivial to add a new package.
