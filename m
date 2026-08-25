From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: bump default version to latest stable release 31.1
Date: Tue, 25 Aug 2026 06:21:31 +0000
Message-ID: <556299.rc3850087581@nixpkgs.nixlore.dev>
In-Reply-To: <556299.patch.b4dc1e199d1b@nixpkgs.nixlore.dev>
References: <556299@nixpkgs.nixlore.dev> <556299.patch.b4dc1e199d1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556299#discussion_r3850087581
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -755,6 +755,7 @@ mapAliases {
>    elixir_1_19 = warnAlias "'elixir_1_19' is deprecated in favor of using the beamPackages sets. Use 'beamPackages.elixir_1_19' instead." beamPackages.elixir_1_19; # added 2026-06-15
>    elixir_ls = throw "'elixir_ls' has been renamed to/replaced by 'elixir-ls'"; # Converted to throw 2025-10-27
>    elm-github-install = throw "'elm-github-install' has been removed as it is abandoned upstream and only supports Elm 0.18.0"; # Added 2025-08-25
> +  emacs30 = throw "'emacs30' has been superseded by 'emacs31' on august 2026"; # Added 2026-08-25

> 'emacs30' has been superseded by 'emacs31' on august 2026

The wording here seems to recommend users to use "internal" attribute names such as `emacs30` and `emacs31` instead of the "public" attribute names such as `emacs`.  Can we avoid that?  Maybe direct users to `emacs`?
