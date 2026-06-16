From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.kulala-nvim: init at 6.14.0-1
Date: Tue, 16 Jun 2026 20:21:41 +0000
Message-ID: <532450.rc3423784593@nixpkgs.nixlore.dev>
In-Reply-To: <532450.patch.7b2b40513cb1@nixpkgs.nixlore.dev>
References: <532450@nixpkgs.nixlore.dev> <532450.patch.7b2b40513cb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532450#discussion_r3423784593
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2020,10 +2020,6 @@ assertNoAdditions {
>        );

We still have to override the parser, because Nvim won't find it on the runtimepath if it's a luarocks dependency.
