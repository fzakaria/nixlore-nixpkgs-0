From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninjabrain-bot: init at 1.5.2
Date: Wed, 17 Jun 2026 19:59:31 +0000
Message-ID: <531299.rc3431079326@nixpkgs.nixlore.dev>
In-Reply-To: <531299.patch.cc55273de485@nixpkgs.nixlore.dev>
References: <531299@nixpkgs.nixlore.dev> <531299.patch.cc55273de485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531299#discussion_r3431079326
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/ninjabrain-bot/package.nix b/pkgs/by-name/ni/ninjabrain-bot/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "ninjabrain-bot";
> +  version = "1.5.2";
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  src = fetchurl {
> +    url = "https://github.com/Ninjabrain1/Ninjabrain-Bot/releases/download/${version}/Ninjabrain-Bot-${version}.jar";

```suggestion
    url = "https://github.com/Ninjabrain1/Ninjabrain-Bot/releases/download/${finalAttrs.version}/Ninjabrain-Bot-${finalAttrs.version}.jar";
```
