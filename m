From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.lsp-format-modifications-nvim: init at 2025-12-11
Date: Fri, 12 Dec 2025 10:04:39 +0000
Message-ID: <469822.rc2613646712@nixpkgs.nixlore.dev>
In-Reply-To: <469822.rc2612171414@nixpkgs.nixlore.dev>
References: <469822@nixpkgs.nixlore.dev> <469822.rc2612171414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469822#discussion_r2613646712
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -7769,6 +7769,19 @@ final: prev: {
>      meta.hydraPlatforms = [ ];
>    };
>  
> +  lsp-format-modifications-nvim = buildVimPlugin {
> +    pname = "lsp-format-modifications.nvim";
> +    version = "2025-07-05";

As an aside: while I'm sure your intentions are good, your phrasing and tone often come across as confrontational. Please try to keep the [NixOS Community Values](https://nixos.org/governance/#community-values-intro) in mind while collaborating 🙂
