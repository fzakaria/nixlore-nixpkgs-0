From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.notmuch-nvim: init at 0.4.0
Date: Wed, 02 Sep 2026 20:10:39 +0000
Message-ID: <559197.rc3918201472@nixpkgs.nixlore.dev>
In-Reply-To: <559197.patch.5036baff3b16@nixpkgs.nixlore.dev>
References: <559197@nixpkgs.nixlore.dev> <559197.patch.5036baff3b16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559197#discussion_r3918201472
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -5,6 +5,12 @@
>    # nixpkgs functions
>    buildGoModule,
>    callPackage,
> +  notmuch,

Nit: this should be in the `Misc dependencies` section
