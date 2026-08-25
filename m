From: "timow" <timow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plwm: init at 0.5
Date: Tue, 25 Aug 2026 20:31:17 +0000
Message-ID: <425585.rc3857077703@nixpkgs.nixlore.dev>
In-Reply-To: <425585.rc3813873190@nixpkgs.nixlore.dev>
References: <425585@nixpkgs.nixlore.dev> <425585.rc3813873190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425585#discussion_r3857077703
X-GitHub-Login: timow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plwm/package.nix b/pkgs/by-name/pl/plwm/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  dontStrip = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm555 bin/plwm -t $out/bin/
> +    install -Dm555 bin/plx.so -t $out/lib/
> +    install -Dm444 docs/plwm.1 -t $out/share/man/man1/

Thanks, updated.
