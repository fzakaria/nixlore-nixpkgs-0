From: "gorillamoe" <gorillamoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vimPlugins: update on 2026-06-15
Date: Tue, 16 Jun 2026 15:11:35 +0000
Message-ID: <532055.rc3421887286@nixpkgs.nixlore.dev>
In-Reply-To: <532055.rc3415868218@nixpkgs.nixlore.dev>
References: <532055@nixpkgs.nixlore.dev> <532055.rc3415868218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532055#discussion_r3421887286
X-GitHub-Login: gorillamoe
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

I'm a total rockspec/luarocks (whatever it's called) noob.. I went don't a nice route of figuring out how to get rid of that error.. took me almost an hour. turns out, it's not even an error. it's just telling me that I'm the owner..

https://github.com/user-attachments/assets/fa441f2b-c048-4e07-8379-2c0831daa9b2

0.2.1 is published now - thanks and now you can start making fun of me 😭
