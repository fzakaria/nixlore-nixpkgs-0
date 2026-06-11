From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbida: 2.14->2.15
Date: Thu, 11 Jun 2026 18:09:34 +0000
Message-ID: <530373.rc3398106154@nixpkgs.nixlore.dev>
In-Reply-To: <530373.patch.75d56b550774@nixpkgs.nixlore.dev>
References: <530373@nixpkgs.nixlore.dev> <530373.patch.75d56b550774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530373#discussion_r3398106154
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fb/fbida/package.nix b/pkgs/by-name/fb/fbida/package.nix
> @@ -1,88 +1,87 @@
> [...]
> -  lirc,
> +  udev,
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "fbida";
> -  version = "2.14";
> +  version = "2.15";

```suggestion
  version = "2.15";
  
  __structuredAttrs = true;
  strictDeps = true;
```
