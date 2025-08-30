From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] vimPlugins: remove `buildVimPlugin` from overrides.nix
Date: Sat, 30 Aug 2025 20:10:52 +0000
Message-ID: <438708.rc2312087936@nixpkgs.nixlore.dev>
In-Reply-To: <438708.rc2312086156@nixpkgs.nixlore.dev>
References: <438708@nixpkgs.nixlore.dev> <438708.rc2312086156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438708#discussion_r2312087936
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -3,7 +3,6 @@
>    stdenv,
>    # nixpkgs functions
>    buildGoModule,
> -  buildVimPlugin,

I was trying to imagine ways to compare the base `pkgs.vimPlugins` with the overlayed `pkgs.vimPlugins`, and assert that no new attributes were added by the overlay. But I like how dead simple and low effort this solution is for catching 90% of issues 😎
