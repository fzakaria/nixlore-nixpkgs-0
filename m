From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gram: init at 2.1.0
Date: Sat, 11 Apr 2026 08:02:28 +0000
Message-ID: <508631.rc3067769881@nixpkgs.nixlore.dev>
In-Reply-To: <508631.patch.1023d5dafaca@nixpkgs.nixlore.dev>
References: <508631@nixpkgs.nixlore.dev> <508631.patch.1023d5dafaca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508631#discussion_r3067769881
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gram/package.nix b/pkgs/by-name/gr/gram/package.nix
> @@ -0,0 +1,212 @@
> [...]
> +    cargo-bundle
> +  ];
> +
> +  dontUseCmakeConfigure = true;
> +
> +  buildInputs = [
> +    libgit2
> +    openssl

For zed-editor, I was able to move this to the Linux-specific dependencies. Gram however seems to also require OpenSSL on darwin. I'm not sure where this difference comes from.
