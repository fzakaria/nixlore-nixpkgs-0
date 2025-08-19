From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers: add m3l6h
Date: Tue, 19 Aug 2025 21:18:48 +0000
Message-ID: <435065.rc2286358995@nixpkgs.nixlore.dev>
In-Reply-To: <435065.patch.97c860635531@nixpkgs.nixlore.dev>
References: <435065@nixpkgs.nixlore.dev> <435065.patch.97c860635531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435065#discussion_r2286358995
X-GitHub-Login: khaneliman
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

```suggestion
      description = "Offline word and synonym completion provider for Neovim";
```

Sorry, realized after pasting the list from the docs, this is probably the more appropriate description. This would avoid the subjective language and flow better.
