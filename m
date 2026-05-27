From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.diffview-plus-nvim: init at 0.34
Date: Wed, 27 May 2026 19:45:10 +0000
Message-ID: <524851.rc3313428314@nixpkgs.nixlore.dev>
In-Reply-To: <524851.rc3313241267@nixpkgs.nixlore.dev>
References: <524851@nixpkgs.nixlore.dev> <524851.rc3313241267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524851#discussion_r3313428314
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1366,6 +1366,54 @@ assertNoAdditions {
>      };
>    });
>  
> +  diffview-nvim-dlyongemallo = super.diffview-nvim.overrideAttrs (old: {

ah, good catch, thanks
