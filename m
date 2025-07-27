From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmrig: patch modprobe path
Date: Sun, 27 Jul 2025 17:53:45 +0000
Message-ID: <428770.rc2234076610@nixpkgs.nixlore.dev>
In-Reply-To: <428770.patch.a2da4cab4b59@nixpkgs.nixlore.dev>
References: <428770@nixpkgs.nixlore.dev> <428770.patch.a2da4cab4b59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428770#discussion_r2234076610
X-GitHub-Login: Aleksanaa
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

Is this a mistake
