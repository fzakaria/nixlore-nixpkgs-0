From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamcontroller: 1.5.0-beta.13 -> 1.5.0-beta.14
Date: Sat, 23 May 2026 03:41:30 +0000
Message-ID: <522686.rc3292023186@nixpkgs.nixlore.dev>
In-Reply-To: <522686.patch.2fa56d6e1ea9@nixpkgs.nixlore.dev>
References: <522686@nixpkgs.nixlore.dev> <522686.patch.2fa56d6e1ea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522686#discussion_r3292023186
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/streamcontroller/package.nix b/pkgs/by-name/st/streamcontroller/package.nix
> @@ -200,7 +200,7 @@ stdenv.mkDerivation {
>  
>    meta = {
>      description = "Elegant Linux app for the Elgato Stream Deck with support for plugins";
> -    homepage = "https://core447.com/";
> +    homepage = "https://steamcontroller.core447.com/";

Welcome! This looks good to me other than the below. Please amend/squash this into the existing commit and force-push.

```suggestion
    homepage = "https://streamcontroller.core447.com/";
```
