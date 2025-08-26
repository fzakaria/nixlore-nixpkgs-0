From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rime-wanxiang: remove buildPhase and close to upstream
Date: Tue, 26 Aug 2025 22:17:55 +0000
Message-ID: <437189.rc2302262974@nixpkgs.nixlore.dev>
In-Reply-To: <437189.patch.72e9aec8ccee@nixpkgs.nixlore.dev>
References: <437189@nixpkgs.nixlore.dev> <437189.patch.72e9aec8ccee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437189#discussion_r2302262974
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-wanxiang/package.nix b/pkgs/by-name/ri/rime-wanxiang/package.nix
> @@ -1,60 +1,35 @@
>  {
>    lib,
> -  fetchFromGitHub,
>    stdenvNoCC,
> -  librime,
> -  rime-data,
> -  nix-update-script,
> +  fetchFromGitHub,

nit: do not move unrelated `fetchFromGitHub` around.  We should not introduce unrelated diff.  Free free to ignore this nitpicking.
