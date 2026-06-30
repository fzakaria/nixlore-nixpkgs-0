From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcon: migrate to pcre2
Date: Tue, 30 Jun 2026 10:26:58 +0000
Message-ID: <533273.rc3498005364@nixpkgs.nixlore.dev>
In-Reply-To: <533273.patch.4cae7ba06677@nixpkgs.nixlore.dev>
References: <533273@nixpkgs.nixlore.dev> <533273.patch.4cae7ba06677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533273#discussion_r3498005364
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rcon/package.nix b/pkgs/by-name/rc/rcon/package.nix
> @@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
>      glib
>      libbsd
>      check
> -    pcre
> +    pcre2

```suggestion
```
