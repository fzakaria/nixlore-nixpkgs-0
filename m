From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reaper-sws-extension: 2.14.0.3 -> 2.14.0.7
Date: Mon, 06 Oct 2025 21:07:07 +0000
Message-ID: <449183.rc2408582345@nixpkgs.nixlore.dev>
In-Reply-To: <449183.patch.24f0b50927e1@nixpkgs.nixlore.dev>
References: <449183@nixpkgs.nixlore.dev> <449183.patch.24f0b50927e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449183#discussion_r2408582345
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reaper-sws-extension/darwin.nix b/pkgs/by-name/re/reaper-sws-extension/darwin.nix
> @@ -33,11 +33,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>          url = "https://github.com/reaper-oss/sws/releases/download/v${finalAttrs.version}/sws_python64.py";
> -        hash = "sha256-Yujj60+jOEfdSZ74cRU1Wxoh7RL2fo/IhJIpa+BDYV0=";
> +        hash = "";
>        })
>        (fetchurl {
>          url = "https://github.com/reaper-oss/sws/releases/download/v${finalAttrs.version}/sws_python32.py";
> -        hash = "sha256-QktzdIDpTvNs9IrH7TOI6LTIBkfuQ3cqw06iqLxSSTI=";
> +        hash = "";

```suggestion
        hash = "sha256-np2r568csSdIS7VZHDASroZlXhpfxXwNn0gROTinWU4=";
```
