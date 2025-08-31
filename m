From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] vimPlugins: strictly enforce only overrides in `overrides.nix`
Date: Sun, 31 Aug 2025 15:17:18 +0000
Message-ID: <438906.rc2312510412@nixpkgs.nixlore.dev>
In-Reply-To: <438906.rc2312495610@nixpkgs.nixlore.dev>
References: <438906@nixpkgs.nixlore.dev> <438906.rc2312495610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438906#discussion_r2312510412
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -3252,10 +3213,6 @@ in
>      }
>    );
>  
> -  ssr = super.ssr-nvim.overrideAttrs {

Looks like it's been like this since it was initially added in https://github.com/NixOS/nixpkgs/pull/202739 (ed360a1c0a9f531b141175c31c7a881a0f29bc5f).

Which name should be the canonical one? `ssr-nvim`?
