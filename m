From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomecast: fix version
Date: Mon, 24 Aug 2026 15:30:25 +0000
Message-ID: <555547.rc3844967960@nixpkgs.nixlore.dev>
In-Reply-To: <555547.rc3844957228@nixpkgs.nixlore.dev>
References: <555547@nixpkgs.nixlore.dev> <555547.rc3844957228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555547#discussion_r3844967960
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnomecast/package.nix b/pkgs/by-name/gn/gnomecast/package.nix
> @@ -12,7 +12,7 @@
>  with python3Packages;
>  buildPythonApplication {
>    pname = "gnomecast";
> -  version = "unstable-2022-04-23";
> +  version = "0-unstable-2022-04-23";

There's a clean semver releases on PyPI, see https://pypi.org/project/gnomecast/#history
