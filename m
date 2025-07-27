From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsign: init at 0.7
Date: Sun, 27 Jul 2025 08:47:05 +0000
Message-ID: <428702.rc2233869305@nixpkgs.nixlore.dev>
In-Reply-To: <428702.rc2233849229@nixpkgs.nixlore.dev>
References: <428702@nixpkgs.nixlore.dev> <428702.rc2233849229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428702#discussion_r2233869305
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsign/package.nix b/pkgs/by-name/zs/zsign/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin/
> +    cp $TMPDIR/zsign $out/bin/
> +
> +    runHook postInstall
> +  '';

Nuh-uh
```
>>> Build OK! -> /nix/store/9z638xjsd70pjjxmdciaay1vm17bc8zx-zsign-0.7/bin/zsign
Running phase: installPhase
install flags: -j8 SHELL=/nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash CXX=c++ BINDIR=/nix/store/9z638xjsd70pjjxmdciaay1vm17bc8zx-zsign-0.7/bin install
make: *** No rule to make target 'install'.  Stop.
error: builder for '/nix/store/03gqz6mffsldv418pia8b50wc54d2jy0-zsign-0.7.drv' failed with exit code 2;
```
