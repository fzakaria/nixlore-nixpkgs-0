From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logstalgia: 1.1.4 -> 1.1.5
Date: Wed, 04 Mar 2026 15:02:27 +0000
Message-ID: <496576.rc2884300442@nixpkgs.nixlore.dev>
In-Reply-To: <496576.rc2884231000@nixpkgs.nixlore.dev>
References: <496576@nixpkgs.nixlore.dev> <496576.rc2884231000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496576#discussion_r2884300442
X-GitHub-Login: iedame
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

Interesting, I added those in the patch PR. I will take a look at the release changelog and diff later.
