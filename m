From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.formats.vimAtoms: init
Date: Mon, 13 Oct 2025 12:49:50 +0000
Message-ID: <442722.rc2426257299@nixpkgs.nixlore.dev>
In-Reply-To: <442722.patch.da23c01b40bb@nixpkgs.nixlore.dev>
References: <442722@nixpkgs.nixlore.dev> <442722.patch.da23c01b40bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442722#discussion_r2426257299
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/settings-options.section.md b/nixos/doc/manual/development/settings-options.section.md
> @@ -343,6 +343,12 @@ have a predefined type and string generator already declared under
>      and returning a set with TOML-specific attributes `type` and
>      `generate` as specified [below](#pkgs-formats-result).
>  
> +`pkgs.formats.vim` { }
> +
> +:   A function taking an empty attribute set (for future extensibility)
> +    and returning a set with Vim-specific attributes `type` and
> +    `generate` as specified [below](#pkgs-formats-result).

It would be very nice if you could document the lib functions here as well.
