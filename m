From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eduvpn-client: 4.6.0 -> 4.7.2
Date: Wed, 30 Sep 2026 11:05:10 +0000
Message-ID: <568572.rc4143865139@nixpkgs.nixlore.dev>
In-Reply-To: <568572.patch.0a64a69ff297@nixpkgs.nixlore.dev>
References: <568572@nixpkgs.nixlore.dev> <568572.patch.0a64a69ff297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568572#discussion_r4143865139
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libeduvpn-common/package.nix b/pkgs/by-name/li/libeduvpn-common/package.nix
> @@ -1,26 +1,34 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://codeberg.org/eduVPN/eduvpn-common/releases/download/${finalAttrs.version}/eduvpn-common-${finalAttrs.version}.tar.xz";
> -    hash = "sha256-pMxcHiX6Ct6QpU13JnoEyqt7bd58dmOxoncIp6PDvgo=";
> +  src = fetchFromCodeberg {
> +    owner = "eduVPN";
> +    repo = "eduvpn-common";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
