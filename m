From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyphen: 2.8.8 -> 2.8.9, switch to github
Date: Mon, 01 Jun 2026 05:10:35 +0000
Message-ID: <523638.rc3331793793@nixpkgs.nixlore.dev>
In-Reply-To: <523638.patch.857aca1e78b1@nixpkgs.nixlore.dev>
References: <523638@nixpkgs.nixlore.dev> <523638.patch.857aca1e78b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523638#discussion_r3331793793
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hyphen/default.nix b/pkgs/development/libraries/hyphen/default.nix
> @@ -36,19 +34,19 @@ stdenv.mkDerivation rec {
> [...]
>      runHook postInstall
>    '';
>  
>    meta = {
>      description = "Text hyphenation library";
>      mainProgram = "substrings.pl";
> -    homepage = "https://sourceforge.net/projects/hunspell/files/Hyphen/";
> +    homepage = "https://hunspell.github.io/";

```suggestion
    homepage = "https://github.com/hunspell/hyphen";
```
Let's differentiate hyphen from hunspell.
