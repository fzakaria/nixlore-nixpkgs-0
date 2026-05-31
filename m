From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: Prepare late-stage packages for cross-compilation
Date: Sun, 31 May 2026 15:59:44 +0000
Message-ID: <507836.rc3330513171@nixpkgs.nixlore.dev>
In-Reply-To: <507836.rc3330444564@nixpkgs.nixlore.dev>
References: <507836@nixpkgs.nixlore.dev> <507836.rc3330444564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507836#discussion_r3330513171
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gzip/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/gzip/static.nix
> @@ -69,7 +67,6 @@ bash.runCommand "${pname}-${version}"
>        --build=${buildPlatform.config} \
>        --host=${hostPlatform.config} \
>        --disable-dependency-tracking \
> -      CC=musl-gcc \
>        CFLAGS=-static

Ok, cool, thanks!
