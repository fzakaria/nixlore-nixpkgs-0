From: "alikaansun" <alikaansun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.jupynvim: init at 0.4.4
Date: Sun, 09 Aug 2026 16:15:53 +0000
Message-ID: <550829.rc3744421877@nixpkgs.nixlore.dev>
In-Reply-To: <550829.rc3744400228@nixpkgs.nixlore.dev>
References: <550829@nixpkgs.nixlore.dev> <550829.rc3744400228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550829#discussion_r3744421877
X-GitHub-Login: alikaansun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/jupynvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/jupynvim/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  pname = "jupynvim";
> +  inherit version src;
> +
> +  # Upstream resolves the backend from an in-tree build directory that only
> +  # exists once its install hook has downloaded or built one. Point the resolver
> +  # at the binary built above and drop the now-dead Rust source. --replace-fail
> +  # so an upstream rename fails the build instead of silently falling through to
> +  # the bare-name $PATH lookup.

Got it! Thanks!
