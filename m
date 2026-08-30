From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] glibc: 2.42-84 -> 2.44-25
Date: Sun, 30 Aug 2026 17:30:51 +0000
Message-ID: <557451.rc3890047112@nixpkgs.nixlore.dev>
In-Reply-To: <557451.patch.55b4fee88a78@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev> <557451.patch.55b4fee88a78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451#discussion_r3890047112
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/glibc/default.nix
> @@ -20,11 +20,11 @@
>  }:
>  let
>    pname = "glibc";
> -  version = "2.42";
> +  version = "2.44";

Could you also update `minimal-bootstrap.glibc-headers`? It's not in the stdenv closure yet, but I'm hoping the package could be useful for cross-compiled minimal-bootstrap later.
