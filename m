From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Sun, 28 Jun 2026 20:57:52 +0000
Message-ID: <535735.rc3488526373@nixpkgs.nixlore.dev>
In-Reply-To: <535735.rc3486443340@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev> <535735.rc3486443340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#discussion_r3488526373
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/patchelf/default.nix b/pkgs/development/tools/misc/patchelf/default.nix
> @@ -24,7 +24,6 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> -  # fails 8 out of 24 tests, problems when loading libc.so.6

I think she’s requesting *removal* of `doCheck` being set (or explicitly setting `true`), since the comment was also removed. If it’s still required for different reason(s), we should specify.
