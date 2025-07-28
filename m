From: "lxl66566" <lxl66566@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmrig: patch modprobe path
Date: Mon, 28 Jul 2025 04:27:00 +0000
Message-ID: <428770.rc2234645407@nixpkgs.nixlore.dev>
In-Reply-To: <428770.rc2234076610@nixpkgs.nixlore.dev>
References: <428770@nixpkgs.nixlore.dev> <428770.rc2234076610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428770#discussion_r2234645407
X-GitHub-Login: lxl66566
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmrig/package.nix b/pkgs/by-name/xm/xmrig/package.nix
> @@ -26,9 +27,13 @@ stdenv.mkDerivation rec {
>    ];
>  
>    postPatch = ''
> -    substituteAllInPlace src/donate.h
> +     substituteAllInPlace src/donate.h

oh i just ran nixfmt and forgot to check it
