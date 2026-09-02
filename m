From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.notmuch-nvim: init at 0.4.0
Date: Wed, 02 Sep 2026 19:50:41 +0000
Message-ID: <559197.rc3918037873@nixpkgs.nixlore.dev>
In-Reply-To: <559197.patch.5036baff3b16@nixpkgs.nixlore.dev>
References: <559197@nixpkgs.nixlore.dev> <559197.patch.5036baff3b16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559197#discussion_r3918037873
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -3161,6 +3167,26 @@ assertNoAdditions {
> [...]
> +    runtimeDeps = [
> +      file
> +      w3m
> +      chafa
> +      mupdf-headless
> +      pandoc
> +      zip
> +    ];

I understand that UX suffers without these dependencies, but optional dependencies must be optional. It is not easy to uninstall them otherwise
