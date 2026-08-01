From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.kenjutu: init at 0.2.4
Date: Sat, 01 Aug 2026 10:11:54 +0000
Message-ID: <547493.rc3695397406@nixpkgs.nixlore.dev>
In-Reply-To: <547493.rc3692546045@nixpkgs.nixlore.dev>
References: <547493@nixpkgs.nixlore.dev> <547493.rc3692546045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547493#discussion_r3695397406
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2021,6 +2022,14 @@ assertNoAdditions {
>      ];
>    };
>  
> +  kenjutu = super.kenjutu.overrideAttrs {
> +    dependencies = [ kenjutu-kjn ];

note: technically, this isn't just a neovim plugin, but also a vscode plugin. In the future, someone might want to package that, in which case the rust package would have to be moved again. 
I'm fine with this as it is and say YAGNI to packaging the rust package separately. It looks like a fairly young (10 stars) LLM-generated project.
