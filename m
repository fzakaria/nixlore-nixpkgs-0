From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-vpn: 6.5.0 -> 6.5.1
Date: Wed, 08 Jul 2026 07:33:29 +0000
Message-ID: <539399.rc3542073118@nixpkgs.nixlore.dev>
In-Reply-To: <539399.patch.49530795fcb6@nixpkgs.nixlore.dev>
References: <539399@nixpkgs.nixlore.dev> <539399.patch.49530795fcb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539399#discussion_r3542073118
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-vpn/darwin.nix b/pkgs/by-name/pr/proton-vpn/darwin.nix
> @@ -4,15 +4,19 @@
> [...]
>    _7zz,
>    fetchurl,
> -  nix-update-script,
> +  writeShellApplication,
> +  curl,
> +  xmlstarlet,
> +  nix,
> +  common-updater-scripts,

Accordingly


```suggestion
  writeShellScript,
  coreutils,
  curl,
  xmlstarlet,
  common-updater-scripts,
```
