From: "M3L6H" <M3L6H@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers: add m3l6h
Date: Tue, 19 Aug 2025 21:21:09 +0000
Message-ID: <435065.rc2286363266@nixpkgs.nixlore.dev>
In-Reply-To: <435065.rc2286358995@nixpkgs.nixlore.dev>
References: <435065@nixpkgs.nixlore.dev> <435065.rc2286358995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435065#discussion_r2286363266
X-GitHub-Login: M3L6H
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -335,6 +335,10 @@ in
>  
>    blink-cmp-words = super.blink-cmp-words.overrideAttrs {
>      dependencies = [ self.blink-cmp ];
> +    meta = {
> +      description = "Fast, offline word and synonym completion provider for Neovim";

No worries. That makes sense. "Fast" is subjective after all :upside_down_face:. I have made the update
