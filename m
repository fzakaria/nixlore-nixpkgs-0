From: "daneov" <daneov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.kenjutu: init at 0.2.4
Date: Fri, 31 Jul 2026 23:42:41 +0000
Message-ID: <547493.rc3693957930@nixpkgs.nixlore.dev>
In-Reply-To: <547493.rc3692546045@nixpkgs.nixlore.dev>
References: <547493@nixpkgs.nixlore.dev> <547493.rc3692546045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547493#discussion_r3693957930
X-GitHub-Login: daneov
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

I took inspiration from SourceGraph's vim plugin. Hope I didn't miss anything obvious. 
Resolving this discussion as this file is now removed.
