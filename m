From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.kenjutu: init at 0.2.4
Date: Fri, 31 Jul 2026 22:40:15 +0000
Message-ID: <547493.rc3693754164@nixpkgs.nixlore.dev>
In-Reply-To: <547493.rc3692546045@nixpkgs.nixlore.dev>
References: <547493@nixpkgs.nixlore.dev> <547493.rc3692546045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547493#discussion_r3693754164
X-GitHub-Login: GaetanLepage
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

There is a `non-generated` folder for vim plugins. There, plugins are defined independently of the automatically generated plugins. You'll find some examples in tree.
