From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosh: init at 0.4.0
Date: Tue, 06 Oct 2026 12:12:31 +0000
Message-ID: <568314.rc4195068565@nixpkgs.nixlore.dev>
In-Reply-To: <568314.rc4187447697@nixpkgs.nixlore.dev>
References: <568314@nixpkgs.nixlore.dev> <568314.rc4187447697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568314#discussion_r4195068565
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosh/package.nix b/pkgs/by-name/co/cosh/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    cosh_bin=$(find target -name cosh -type f -executable | head -n 1)
> +    mkdir -p "target/release"
> +    ln -sf "$PWD/$cosh_bin" target/release/cosh
> +    make all prefix="$out"
> +  '';
> +
> +  # Tests require:
> +  # • /etc/resolv.conf (VM::new panics without)

If you've reported it upstream, it's nice to include a link here so others know.
