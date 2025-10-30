From: "Rexcrazy804" <Rexcrazy804@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wl-shimeji: init at 0.0.2-unstable-2025-10-28
Date: Thu, 30 Oct 2025 08:36:28 +0000
Message-ID: <456583.rc2476870787@nixpkgs.nixlore.dev>
In-Reply-To: <456583.patch.5f4796e60ee1@nixpkgs.nixlore.dev>
References: <456583@nixpkgs.nixlore.dev> <456583.patch.5f4796e60ee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456583#discussion_r2476870787
X-GitHub-Login: Rexcrazy804
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-shimeji/package.nix b/pkgs/by-name/wl/wl-shimeji/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  pname = "shimejictl";
> +  version = "0.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "CluelessCatBurger";
> +    repo = "wl_shimeji";
> +    rev = "bf0150a313c3df271d249d3e14a17b48193f67e8";
> +    hash = "sha256-KuqKzIU8AYz/0/1++b8EuefLOoHF5oQELG1py7cI+rw=";

this hash is invalid
```
error: hash mismatch in fixed-output derivation '/nix/store/w93ysywbwipsa11659yxhyp49p0csdan-source.drv':
         specified: sha256-KuqKzIU8AYz/0/1++b8EuefLOoHF5oQELG1py7cI+rw=
            got:    sha256-ag3MHyyfo+2yZxPSBZgBsVZ4a6nLSv1KMUcYS34lIiM=
error: Cannot build '/nix/store/yv9pcmly81y2rspq9x7759ljh6nnmqzz-shimejictl-0.0.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/drcwx3f1s7wx0aicv1bhn6y3k301jssr-shimejictl-0.0.2-dev
         /nix/store/p4cld9ii4shw2dxh3ls79v2kfarw6k23-shimejictl-0.0.2
```
