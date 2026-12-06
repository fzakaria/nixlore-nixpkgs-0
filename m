From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logstalgia: 1.1.4 -> 1.1.5
Date: Sun, 06 Dec 2026 22:34:54 +0000
Message-ID: <496576.rc4819218434@nixpkgs.nixlore.dev>
In-Reply-To: <496576.rc2884231000@nixpkgs.nixlore.dev>
References: <496576@nixpkgs.nixlore.dev> <496576.rc2884231000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496576#discussion_r4819218434
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logstalgia/package.nix b/pkgs/by-name/lo/logstalgia/package.nix
> @@ -21,20 +21,13 @@
> [...]
> -    # Fix build with boost 1.89
> -    rm m4/ax_boost_system.m4
> -    substituteInPlace configure.ac \
> -      --replace-fail "AX_BOOST_SYSTEM" ""
> -  '';
> -
>    nativeBuildInputs = [
>      autoreconfHook

it is fine to keep that :)
