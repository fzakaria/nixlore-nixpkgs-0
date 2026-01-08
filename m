From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ansiterminal: fix licenses
Date: Thu, 08 Jan 2026 11:49:36 +0000
Message-ID: <478001.rc2672046624@nixpkgs.nixlore.dev>
In-Reply-To: <478001.patch.ace5e37d5d6a@nixpkgs.nixlore.dev>
References: <478001@nixpkgs.nixlore.dev> <478001.patch.ace5e37d5d6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478001#discussion_r2672046624
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ansiterminal/default.nix b/pkgs/development/ocaml-modules/ansiterminal/default.nix
> @@ -27,7 +27,10 @@ buildDunePackage rec {
>        this part is currently work in progress).
>      '';
>      homepage = "https://github.com/Chris00/ANSITerminal";
> -    license = lib.licenses.lgpl3;
> +    license = with lib.licenses; [
> +      lgpl3

Nit: as it 's or later, `lgpl3Plus` would be more correct.

```suggestion
      lgpl3Plus
```
