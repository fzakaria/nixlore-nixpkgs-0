From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] burpsuite: package overhaul, modernization
Date: Sun, 29 Nov 2026 15:53:14 +0000
Message-ID: <586838.rc4732079538@nixpkgs.nixlore.dev>
In-Reply-To: <586838.patch.dffea485cb50@nixpkgs.nixlore.dev>
References: <586838@nixpkgs.nixlore.dev> <586838.patch.dffea485cb50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586838#discussion_r4732079538
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/burpsuite/package.nix b/pkgs/by-name/bu/burpsuite/package.nix
> @@ -1,96 +1,145 @@
> [...]
> -  buildFHSEnv,
> +  stdenvNoCC,
>    fetchurl,
> -  jdk,
> +  jre,
> +  copyDesktopItems,
> +  makeBinaryWrapper,
> +  makeShellWrapper,

According to the [nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#fun-makeWrapper) `makeBinaryWrapper` is usually preferred.

```suggestion
```
