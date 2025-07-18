From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 9.1.1475 -> 9.1.1566
Date: Fri, 18 Jul 2025 23:26:20 +0000
Message-ID: <426497.rc2217033402@nixpkgs.nixlore.dev>
In-Reply-To: <426497.patch.0d3a5cac50cb@nixpkgs.nixlore.dev>
References: <426497@nixpkgs.nixlore.dev> <426497.patch.0d3a5cac50cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426497#discussion_r2217033402
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/common.nix b/pkgs/applications/editors/vim/common.nix
> @@ -1,6 +1,6 @@
>  { lib, fetchFromGitHub }:
>  rec {
> -  version = "9.1.1475";
> +  version = "9.1.1566";

Shouldn't the hash also change about 10 lines down? This reads like it bumps the version but still uses the old source code, that wouldn't be good.
