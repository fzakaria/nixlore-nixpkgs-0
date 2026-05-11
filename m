From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-hll2310d: init at 4.0.0-1
Date: Mon, 11 May 2026 04:29:24 +0000
Message-ID: <484341.rc3216355762@nixpkgs.nixlore.dev>
In-Reply-To: <484341.patch.15206a877d5d@nixpkgs.nixlore.dev>
References: <484341@nixpkgs.nixlore.dev> <484341.patch.15206a877d5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484341#discussion_r3216355762
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-hll2310d/package.nix b/pkgs/by-name/cu/cups-brother-hll2310d/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +  ];
> +  buildInputs = [ perl ];
> +
> +  dontUnpack = true;
> +
> +  src = fetchurl {
> +    url = "https://download.brother.com/pub/com/linux/linux/packages/hll2310dpdrv-${version}.i386.deb";
> +    sha256 = "1d21fp67xrjjvpn8dw0mvr2ykmaxkmx9q5317p41b27ankmg5sc3";

```suggestion
    hash = "sha256-g+ny6rTqiBXIPWEUnHqdXdXpRd4V8Ibs3VLmfsx1QbQ=";
```
This is now the preferred way to represent it. (I've recalculated the hash for the new format for you.)
