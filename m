From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers: add m3l6h
Date: Tue, 19 Aug 2025 21:07:06 +0000
Message-ID: <435065.rc2286336085@nixpkgs.nixlore.dev>
In-Reply-To: <435065.rc2286327872@nixpkgs.nixlore.dev>
References: <435065@nixpkgs.nixlore.dev> <435065.rc2286327872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435065#discussion_r2286336085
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
> +      description = "A fast and offline word and synonym completion provider for Neovim";

Yeah, there's a lot of documentation it's overwhelming... 

```
 * `meta.description` must:
  * Be short, just one sentence.
  * Be capitalized.
  * Not start with the definite or an indefinite article.
  * Not start with the package name.
    * More generally, it should not refer to the package name.
  * Not end with a period (or any punctuation for that matter).
  * Provide factual information.
    * Avoid subjective language.
```
