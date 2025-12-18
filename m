From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.nvim-treesitter-legacy: init
Date: Thu, 18 Dec 2025 19:46:42 +0000
Message-ID: <472119.rc2632425105@nixpkgs.nixlore.dev>
In-Reply-To: <472119.patch.1ba246a93fa6@nixpkgs.nixlore.dev>
References: <472119@nixpkgs.nixlore.dev> <472119.patch.1ba246a93fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472119#discussion_r2632425105
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1563,8 +1563,8 @@ assertNoAdditions {
>  
>    kulala-nvim = super.kulala-nvim.overrideAttrs {

This one is actually depending on a migration https://github.com/mistweaverco/kulala.nvim/issues/790 https://github.com/mistweaverco/kulala.nvim/blob/9fc4831a116fb32b0fd420ed483f5102a873446a/lua/kulala/config/init.lua#L49
