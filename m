From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.lsp-format-modifications-nvim: init at 2025-12-11
Date: Fri, 12 Dec 2025 09:01:02 +0000
Message-ID: <469822.rc2613455196@nixpkgs.nixlore.dev>
In-Reply-To: <469822.rc2612171414@nixpkgs.nixlore.dev>
References: <469822@nixpkgs.nixlore.dev> <469822.rc2612171414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469822#discussion_r2613455196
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

> Then fix the script before adding more packages that violate rules!

Let's not get overly dramatic.

- Yes, we have [guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning) on version numbering.
- Yes, the current script violates those.
- No, this isn't new.
- No, we don't need to knee-jerk react to this.
- Yes, we should fix it as-and-when someone is motivated.
