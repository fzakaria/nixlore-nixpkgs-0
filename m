From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: update on 2026-06-15
Date: Tue, 16 Jun 2026 10:57:40 +0000
Message-ID: <532055.rc3420152884@nixpkgs.nixlore.dev>
In-Reply-To: <532055.rc3415868218@nixpkgs.nixlore.dev>
References: <532055@nixpkgs.nixlore.dev> <532055.rc3415868218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532055#discussion_r3420152884
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2012,10 +2013,19 @@ assertNoAdditions {
> [...]
> +            rev = "cb7a092a6e9923f611c34d0448a9084c9949c923";
> +            hash = "sha256-waldW9KmNMY7sFanW6sqVMURwhseH/BnpqDwGJd36oY=";
> +          };
>            generate = false;
> +          meta = {
> +            description = "Tree-sitter grammar for Kulala HTTP files";
> +            homepage = "https://github.com/mistweaverco/tree-sitter-kulala-http";
> +          };

- https://github.com/mistweaverco/tree-sitter-kulala-http/pull/1
