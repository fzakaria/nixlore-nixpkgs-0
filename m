From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x11docker: 7.6.0-unstable-2024-04-04 -> 7.8.0
Date: Mon, 09 Mar 2026 22:15:01 +0000
Message-ID: <497617.rc2908215177@nixpkgs.nixlore.dev>
In-Reply-To: <497617.patch.64fccee9ae3d@nixpkgs.nixlore.dev>
References: <497617@nixpkgs.nixlore.dev> <497617.patch.64fccee9ae3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497617#discussion_r2908215177
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/x1/x11docker/package.nix b/pkgs/by-name/x1/x11docker/package.nix
> @@ -25,14 +25,14 @@
> [...]
> +  version = "7.8.0";
>    src = fetchFromGitHub {
>      owner = "mviereck";
>      repo = "x11docker";
> -    rev = "cb29a996597839239e482409b895353b1097ce3b";
> -    sha256 = "sha256-NYMr2XZ4m6uvuIGO+nzX2ksxtVLJL4zy/JebxeAvqD4=";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-mOxPNT6psRBTuTrMgASBTBr3dZzCSxanSkHKF84lmO8=";

```suggestion
    hash = "sha256-mOxPNT6psRBTuTrMgASBTBr3dZzCSxanSkHKF84lmO8=";
```
