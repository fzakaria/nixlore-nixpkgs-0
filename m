From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-pairs: 0.4.1 -> 0.5.0
Date: Sun, 24 May 2026 09:39:36 +0000
Message-ID: <523577.rc3294211991@nixpkgs.nixlore.dev>
In-Reply-To: <523577.patch.c70c207e6fc6@nixpkgs.nixlore.dev>
References: <523577@nixpkgs.nixlore.dev> <523577.patch.c70c207e6fc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523577#discussion_r3294211991
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/blink-pairs/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/blink-pairs/default.nix
> @@ -51,6 +51,10 @@ vimUtils.buildVimPlugin {
>        ln -s ${blink-pairs-lib}/lib/libblink_pairs${ext} target/release/
>      '';
>  
> +  nvimSkipModules = [
> +    "repro"

Can you please add a short comment with the error message and/or an explanation for why we skip this module?
