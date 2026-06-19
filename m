From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update patchance 1.1.0 to 1.4.0
Date: Fri, 19 Jun 2026 03:40:25 +0000
Message-ID: <533120.rc3440128926@nixpkgs.nixlore.dev>
In-Reply-To: <533120.rc3440048333@nixpkgs.nixlore.dev>
References: <533120@nixpkgs.nixlore.dev> <533120.rc3440048333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533120#discussion_r3440128926
X-GitHub-Login: unclechu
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

Replaced all `python3Packages.*` occurrences with `python3.pkgs` and removed `python3Packages` dependency.
