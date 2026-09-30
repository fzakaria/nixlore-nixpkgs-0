From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eduvpn-client: 4.6.0 -> 4.7.2
Date: Wed, 30 Sep 2026 11:05:03 +0000
Message-ID: <568572.rc4143864079@nixpkgs.nixlore.dev>
In-Reply-To: <568572.patch.9f91ae17eebc@nixpkgs.nixlore.dev>
References: <568572@nixpkgs.nixlore.dev> <568572.patch.9f91ae17eebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568572#discussion_r4143864079
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/eduvpn-client/package.nix b/pkgs/by-name/ed/eduvpn-client/package.nix
> @@ -13,14 +13,15 @@
> [...]
> +  version = "4.7.2";
>    pyproject = true;
> +  build-system = [ python3Packages.setuptools ];
>  
>    src = fetchFromCodeberg {
>      owner = "eduVPN";
>      repo = "linux-app";
>      rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
