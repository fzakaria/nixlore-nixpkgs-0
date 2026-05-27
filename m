From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faac: 1.31.1 -> 1.50
Date: Wed, 27 May 2026 15:13:44 +0000
Message-ID: <524576.rc3311785258@nixpkgs.nixlore.dev>
In-Reply-To: <524576.patch.9e03c05be69d@nixpkgs.nixlore.dev>
References: <524576@nixpkgs.nixlore.dev> <524576.patch.9e03c05be69d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524576#discussion_r3311785258
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faac/package.nix b/pkgs/by-name/fa/faac/package.nix
> @@ -2,33 +2,36 @@
>    lib,
>    stdenv,
>    fetchFromGitHub,
> -  autoreconfHook,
> -  mp4v2Support ? true,
> -  mp4v2,

Only thing related to that I could find is https://github.com/knik0/faac/pull/38 which suggests it is not required anymore and that fact that the code does not reference it at all.
