From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.virtualbox: move to pkgs/by-name/vi/virtualbox/kernel.nix and fix override
Date: Sat, 28 Nov 2026 22:57:09 +0000
Message-ID: <594659.rc4729145965@nixpkgs.nixlore.dev>
In-Reply-To: <594659.patch.0ef46068eaf7@nixpkgs.nixlore.dev>
References: <594659@nixpkgs.nixlore.dev> <594659.patch.0ef46068eaf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594659#discussion_r4729145965
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/virtualboxExtpack/package.nix b/pkgs/by-name/vi/virtualboxExtpack/package.nix
> @@ -1,7 +1,7 @@
>  {
>    fetchurl,
>    lib,
> -  virtualbox,
> +  virtualboxHardened,

Unused
```suggestion
```
