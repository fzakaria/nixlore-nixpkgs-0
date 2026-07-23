From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.meta.getDarwinApp{,'}: init
Date: Thu, 23 Jul 2026 20:26:06 +0000
Message-ID: <539500.rc3641163360@nixpkgs.nixlore.dev>
In-Reply-To: <539500.patch.eb400286d808@nixpkgs.nixlore.dev>
References: <539500@nixpkgs.nixlore.dev> <539500.patch.eb400286d808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539500#discussion_r3641163360
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linear/package.nix b/pkgs/by-name/li/linear/package.nix
> @@ -40,6 +40,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    meta = {
>      description = "App to manage software development and track bugs";
>      homepage = "https://linear.app/";
> +    mainDarwinApp = "Linear.app";

The `.app` extension seems mandatory, could `getDarwinApp` add it automatically? These would then become:
```suggestion
    mainDarwinApp = "Linear";
```
