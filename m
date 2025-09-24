From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uni-sync: 0.2.0 -> 0.3.1
Date: Wed, 24 Sep 2025 17:01:35 +0000
Message-ID: <445816.rc2376445508@nixpkgs.nixlore.dev>
In-Reply-To: <445816.patch.914759978bfd@nixpkgs.nixlore.dev>
References: <445816@nixpkgs.nixlore.dev> <445816.patch.914759978bfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445816#discussion_r2376445508
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/uni-sync/package.nix b/pkgs/by-name/un/uni-sync/package.nix
> @@ -3,28 +3,27 @@
> [...]
> +  version = "0.3.1";
>  
>    src = fetchFromGitHub {
>      owner = "EightB1ts";
>      repo = "uni-sync";
> -    rev = "ca349942c06fabcc028ce24e79fc6ce7c758452b";
> -    hash = "sha256-K2zX3rKtTaKO6q76xlxX+rDLL0gEsJ2l8x/s1vsp+ZQ=";
> +    rev = version;

```suggestion
    rev = finalAttrs.version;
```
