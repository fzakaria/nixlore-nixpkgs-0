From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh-askpass: init at 10.2.p1
Date: Wed, 14 Jan 2026 05:09:13 +0000
Message-ID: <478773.rc2688977795@nixpkgs.nixlore.dev>
In-Reply-To: <478773.patch.c7b2723168a3@nixpkgs.nixlore.dev>
References: <478773@nixpkgs.nixlore.dev> <478773.patch.c7b2723168a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478773#discussion_r2688977795
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openssh-askpass/package.nix b/pkgs/by-name/op/openssh-askpass/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  buildPhase = ''
> +    make -C contrib gnome-ssh-askpass3
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/libexec
> +    cp -a contrib/gnome-ssh-askpass3 $out/libexec/gtk-ssh-askpass

~~does this archive files that are unneeded like intermediate build artifacts or just the necessary stuff?~~ I see, it looks fine to me :+1:
