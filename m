From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update patchance 1.1.0 to 1.4.0
Date: Fri, 19 Jun 2026 03:04:40 +0000
Message-ID: <533120.rc3440048333@nixpkgs.nixlore.dev>
In-Reply-To: <533120.patch.db5b29f2e824@nixpkgs.nixlore.dev>
References: <533120@nixpkgs.nixlore.dev> <533120.patch.db5b29f2e824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533120#discussion_r3440048333
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/patchance/package.nix b/pkgs/by-name/pa/patchance/package.nix
> @@ -1,47 +1,85 @@
>  {
>    lib,
>    fetchurl,
> +  python3,
>    python3Packages,

Irrelevant to the suspicious build error though, it should only take python3

and instead of `python3Packages.qt6`, `python3.pkgs.qt6`.
