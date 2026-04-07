From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigenmath: 340-unstable-2025-05-05 -> 350
Date: Tue, 07 Apr 2026 20:06:15 +0000
Message-ID: <507546.rc3047584938@nixpkgs.nixlore.dev>
In-Reply-To: <507546.patch.e8446224d416@nixpkgs.nixlore.dev>
References: <507546@nixpkgs.nixlore.dev> <507546.patch.e8446224d416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507546#discussion_r3047584938
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eigenmath/package.nix b/pkgs/by-name/ei/eigenmath/package.nix
> @@ -23,14 +23,14 @@ stdenv.mkDerivation {
> [...]
>      ''
>        runHook preCheck
> -
> -      for testcase in selftest1 selftest2; do
> -        ${emulator} ./eigenmath "test/$testcase"
> -      done
> -
> +      echo -e "clear\nstatus\nexit" >> test/selftest

Why this?
