From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.rmlint: fix build
Date: Wed, 11 Nov 2026 23:08:49 +0000
Message-ID: <577125.rc4544233705@nixpkgs.nixlore.dev>
In-Reply-To: <577125.rc4517145885@nixpkgs.nixlore.dev>
References: <577125@nixpkgs.nixlore.dev> <577125.rc4517145885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577125#discussion_r4544233705
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rmlint/package.nix b/pkgs/by-name/rm/rmlint/package.nix
> @@ -14,6 +14,7 @@
>    pkg-config,
>    polkit,
>    python3,

python3 and python3Packages are not supposed to be mixed. The general guidance is to use either python3 or python3Packages.
