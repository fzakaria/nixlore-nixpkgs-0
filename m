From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-mfcl2710dw: init at 4.0.0-1
Date: Fri, 13 Feb 2026 14:55:55 +0000
Message-ID: <490014.rc2804631115@nixpkgs.nixlore.dev>
In-Reply-To: <490014.patch.4093ecd6c2ae@nixpkgs.nixlore.dev>
References: <490014@nixpkgs.nixlore.dev> <490014.patch.4093ecd6c2ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490014#discussion_r2804631115
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-mfcl2710dw/package.nix b/pkgs/by-name/cu/cups-brother-mfcl2710dw/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    autoPatchelfHook
> +  ];
> +  buildInputs = [ perl ];
> +
> +  dontUnpack = true;
> +
> +  src = fetchurl {
> +    url = "https://download.brother.com/welcome/dlf103526/mfcl2710dwpdrv-${version}.i386.deb";

```suggestion
    url = "https://download.brother.com/welcome/dlf103526/mfcl2710dwpdrv-${finalAttrs.version}.i386.deb";
```
