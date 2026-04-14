From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dashy-ui: 3.1.1-unstable-2025-09-12 -> 3.3.0
Date: Tue, 14 Apr 2026 12:35:46 +0000
Message-ID: <508296.rc3079467502@nixpkgs.nixlore.dev>
In-Reply-To: <508296.patch.065c5280d70a@nixpkgs.nixlore.dev>
References: <508296@nixpkgs.nixlore.dev> <508296.patch.065c5280d70a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508296#discussion_r3079467502
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dashy-ui/package.nix b/pkgs/by-name/da/dashy-ui/package.nix
> @@ -12,24 +12,26 @@
> [...]
> -  version = "3.1.1-unstable-2025-09-12";
> +  version = "3.2.12";
>    src = fetchFromGitHub {
>      owner = "lissy93";
>      repo = "dashy";
> -    rev = "e70ade555fdccf4e723a90f8a2d46fcf83645c4f";
> -    hash = "sha256-edsGHc6Hi306aq+TA2g5FL/ZYNfExbcgHS5PWF9O0+0=";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
