From: "FredeHoey" <FredeHoey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.perfanno-nvim: remove gperf dependency
Date: Wed, 03 Sep 2025 08:33:27 +0000
Message-ID: <439772.rc2318209875@nixpkgs.nixlore.dev>
In-Reply-To: <439772.rc2318204788@nixpkgs.nixlore.dev>
References: <439772@nixpkgs.nixlore.dev> <439772.rc2318204788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439772#discussion_r2318209875
X-GitHub-Login: FredeHoey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2910,8 +2910,6 @@ assertNoAdditions {
>    });
>  
>    perfanno-nvim = super.perfanno-nvim.overrideAttrs (old: {
> -    dependencies = [ gperf ];
> -
>      meta = old.meta // {
>        maintainers = with lib.maintainers; [ fredeb ];
>      };

That's my account, but I changed the name, it could probably just be removed
