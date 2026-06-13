From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ergohaven-entropy: init at 0.3.1
Date: Sat, 13 Jun 2026 18:09:58 +0000
Message-ID: <531390.rc3408383846@nixpkgs.nixlore.dev>
In-Reply-To: <531390.patch.023cd6adce56@nixpkgs.nixlore.dev>
References: <531390@nixpkgs.nixlore.dev> <531390.patch.023cd6adce56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531390#discussion_r3408383846
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/ergohaven-entropy/package.nix b/pkgs/by-name/er/ergohaven-entropy/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +            lib.makeLibraryPath [
> +              wayland
> +              libglvnd
> +              libxkbcommon
> +            ]
> +          } \
> +          --set XKB_CONFIG_ROOT ${xkeyboard-config}/share/X11/xkb
> +  '';

Incorrect whitespace formatting.
