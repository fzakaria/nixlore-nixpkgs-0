From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-cmp-words: init at 2025-06-26
Date: Thu, 31 Jul 2025 22:44:59 +0000
Message-ID: <429971.rc2246523965@nixpkgs.nixlore.dev>
In-Reply-To: <429971.patch.d131f4bdf515@nixpkgs.nixlore.dev>
References: <429971@nixpkgs.nixlore.dev> <429971.patch.d131f4bdf515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429971#discussion_r2246523965
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -333,6 +333,15 @@ in
> [...]
>    };
>  
> +  blink-cmp-words = super.blink-cmp-words.overrideAttrs {
> +    dependencies = [ self.blink-cmp ];
> +    nvimSkipModules = [
> +      "blink-cmp-words.dictionary"
> +      "blink-cmp-words.source"
> +      "blink-cmp-words.thesaurus"

Can you add a short comment above these to explain why they need to be skipped please?
