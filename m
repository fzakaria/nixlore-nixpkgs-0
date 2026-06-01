From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyphen: 2.8.8 -> 2.8.9, switch to github
Date: Mon, 01 Jun 2026 05:09:46 +0000
Message-ID: <523638.rc3331790320@nixpkgs.nixlore.dev>
In-Reply-To: <523638.patch.857aca1e78b1@nixpkgs.nixlore.dev>
References: <523638@nixpkgs.nixlore.dev> <523638.patch.857aca1e78b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523638#discussion_r3331790320
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hyphen/default.nix b/pkgs/development/libraries/hyphen/default.nix
> @@ -36,19 +34,19 @@ stdenv.mkDerivation rec {
> [...]
>      # license
> -    install -D -m644 COPYING "$out/share/licenses/${pname}/LICENSE"
> +    install -D -m644 COPYING "$out/share/licenses/hyphen/LICENSE"
>      runHook postInstall
>    '';
>  
>    meta = {
>      description = "Text hyphenation library";

```suggestion
    changelog = "https://github.com/hunspell/hyphen/blob/${finalAttrs.src.tag}/NEWS";
    description = "Text hyphenation library";
```
