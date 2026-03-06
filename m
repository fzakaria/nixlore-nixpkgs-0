From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logstalgia: 1.1.4 -> 1.1.5
Date: Fri, 06 Mar 2026 17:55:31 +0000
Message-ID: <496576.rc2897089760@nixpkgs.nixlore.dev>
In-Reply-To: <496576.rc2884231000@nixpkgs.nixlore.dev>
References: <496576@nixpkgs.nixlore.dev> <496576.rc2884231000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496576#discussion_r2897089760
X-GitHub-Login: purcell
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

* [Changelog](https://github.com/acaudwell/Logstalgia/blob/823a1a4dbdba8f682e2d31851c11e369e50aa0f7/ChangeLog#L1-L3)
* [Release diff](https://github.com/acaudwell/Logstalgia/compare/logstalgia-1.1.4...logstalgia-1.1.5)
