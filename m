From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: standardize descriptions according to style guide
Date: Mon, 04 Aug 2025 12:08:10 +0000
Message-ID: <430180.rc2251283189@nixpkgs.nixlore.dev>
In-Reply-To: <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
References: <430180@nixpkgs.nixlore.dev> <430180.patch.a4e756ed03b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430180#discussion_r2251283189
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/arx-libertatis/default.nix b/pkgs/games/arx-libertatis/default.nix
> @@ -85,11 +85,7 @@ stdenv.mkDerivation rec {
> [...]
>  
>    meta = {
> -    description = ''
> -      A cross-platform, open source port of Arx Fatalis, a 2002
> -      first-person role-playing game / dungeon crawler
> -      developed by Arkane Studios.
> -    '';
> +    description = "Cross-platform, open source port of Arx Fatalis, a 2002 first-person role-playing game / dungeon crawler developed by Arkane Studios";

Probably split into a long description, if we want to keep the extra detail

```suggestion
    description = "First-person role-playing game / dungeon crawler";
```
