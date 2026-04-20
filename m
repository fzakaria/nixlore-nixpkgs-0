From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cdemu: migrate to by-name and refactor definitions
Date: Mon, 20 Apr 2026 00:09:37 +0000
Message-ID: <458540.rc3107734369@nixpkgs.nixlore.dev>
In-Reply-To: <458540.patch.a156cab325be@nixpkgs.nixlore.dev>
References: <458540@nixpkgs.nixlore.dev> <458540.patch.a156cab325be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458540#discussion_r3107734369
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdemu-client/package.nix b/pkgs/by-name/cd/cdemu-client/package.nix
> @@ -1,17 +1,42 @@
> [...]
>  
> -{
> -  inherit pname version;
>    src = fetchurl {
> -    url = "mirror://sourceforge/cdemu/${pname}-${version}.tar.xz";
> -    inherit hash;
> +    url = "mirror://sourceforge/cdemu/cdemu-client-${finalAttrs.version}.tar.xz";
> +    hash = "sha256-py2F61v8vO0BCM18GCflAiD48deZjbMM6wqoCDZsOd8=";

```suggestion
    hash = "sha256-WiKm00ZKUDeHX6RII4+JKruAzUyWzZWyI0iZeDqksnA=";
```
