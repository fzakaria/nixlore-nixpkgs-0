From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cdemu: migrate to by-name and refactor definitions
Date: Mon, 20 Apr 2026 00:10:33 +0000
Message-ID: <458540.rc3107735445@nixpkgs.nixlore.dev>
In-Reply-To: <458540.patch.a156cab325be@nixpkgs.nixlore.dev>
References: <458540@nixpkgs.nixlore.dev> <458540.patch.a156cab325be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458540#discussion_r3107735445
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gcdemu/package.nix b/pkgs/by-name/gc/gcdemu/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +python3Packages.buildPythonApplication (finalAttrs: {
> +  pname = "gcdemu";
> +  version = "3.2.6";
> +
> +  src = fetchurl {
> +    url = "mirror://sourceforge/cdemu/gcdemu-${finalAttrs.version}.tar.xz";
> +    hash = "sha256-w4vzKoSotL5Cjfr4Cu4YhNSWXJqS+n/vySrwvbhR1zA=";

```suggestion
  version = "3.3.0";

  src = fetchurl {
    url = "mirror://sourceforge/cdemu/gcdemu-${finalAttrs.version}.tar.xz";
    hash = "sha256-C9d4Rv47kQhs2kbTCwAUcdm+dcljA8IVkwhLJHJpUS0=";
```
