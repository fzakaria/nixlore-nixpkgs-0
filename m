From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xorg-server: 21.1.21 -> 21.1.22
Date: Wed, 15 Apr 2026 11:47:33 +0000
Message-ID: <510184.rc3086188341@nixpkgs.nixlore.dev>
In-Reply-To: <510184.patch.c652ef26f955@nixpkgs.nixlore.dev>
References: <510184@nixpkgs.nixlore.dev> <510184.patch.c652ef26f955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510184#discussion_r3086188341
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xorg-server/package.nix b/pkgs/by-name/xo/xorg-server/package.nix
> @@ -57,7 +57,7 @@
>  }:
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "xorg-server";
> -  version = "21.1.21";
> +  version = "21.1.22";

```suggestion
  # `xvfb` inherits `version` and `src` from here, leading to many rebuilds. If
  # necessary, these can be moved out of lockstep in order to merge updates
  # quickly.
  version = "21.1.22";
```

It might be useful to folks in the future to leave a comment that looks something like this? Unsure, I'll leave it up to you. I don't know how often and serious xorg-server updates tend to be—they seem fairly uncommon.
