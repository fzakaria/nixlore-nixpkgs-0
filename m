From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlpage: fix build with system libraries
Date: Fri, 20 Nov 2026 20:28:18 +0000
Message-ID: <589359.rc4647321823@nixpkgs.nixlore.dev>
In-Reply-To: <589359.patch.fca714e7f659@nixpkgs.nixlore.dev>
References: <589359@nixpkgs.nixlore.dev> <589359.patch.fca714e7f659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589359#discussion_r4647321823
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlpage/package.nix b/pkgs/by-name/sq/sqlpage/package.nix
> @@ -1,4 +1,5 @@
>  {
> +  aws-lc,

seems like this is related to https://github.com/NixOS/nixpkgs/issues/570938
