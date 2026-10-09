From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onlyoffice: init
Date: Fri, 09 Oct 2026 11:47:43 +0000
Message-ID: <571532.rc4229754833@nixpkgs.nixlore.dev>
In-Reply-To: <571532.patch.3fc4bd2db659@nixpkgs.nixlore.dev>
References: <571532@nixpkgs.nixlore.dev> <571532.patch.3fc4bd2db659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571532#discussion_r4229754833
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
> @@ -3,6 +3,10 @@
>    lib,
>    fetchurl,
>    buildFHSEnv,
> +  symlinkJoin,
> +  runCommand,
> +  corefonts,

Unused

```suggestion
```
