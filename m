From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] zellijPlugins: add more plugins
Date: Thu, 28 May 2026 15:59:26 +0000
Message-ID: <524984.rc3319079657@nixpkgs.nixlore.dev>
In-Reply-To: <524984.r4382587805@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev> <524984.r4382587805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984#discussion_r3319079657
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

I think making this overridable is preferred (prob with docker the default)we don't want to ship a nontrivially broken package
