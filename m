From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia: init at 5.0.0-beta.4
Date: Thu, 23 Jul 2026 16:40:05 +0000
Message-ID: <544908.rc3639811030@nixpkgs.nixlore.dev>
In-Reply-To: <544908.patch.9cb11c26a2fc@nixpkgs.nixlore.dev>
References: <544908@nixpkgs.nixlore.dev> <544908.patch.9cb11c26a2fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544908#discussion_r3639811030
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia/package.nix b/pkgs/by-name/no/noctalia/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +    repo = "noctalia";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-jXz2vFHgidbyU46ScROLSuBIhsqqtyqNu2M0tmGX/FA=";
> +  };
> +
> +  strictDeps = true;
> +
> +  postPatch = ''

Instead of patching, you can just disable these flags with the meson `native_optimizations` option, see here: https://github.com/noctalia-dev/noctalia/blob/4c2dcd0995f9c570c0ced95561bf5e4685e2ad1b/meson_options.txt#L4
