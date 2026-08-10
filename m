From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shdoc: init at 1.4
Date: Mon, 10 Aug 2026 20:14:02 +0000
Message-ID: <542050.rc3753015078@nixpkgs.nixlore.dev>
In-Reply-To: <542050.patch.dc3b0947a213@nixpkgs.nixlore.dev>
References: <542050@nixpkgs.nixlore.dev> <542050.patch.dc3b0947a213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542050#discussion_r3753015078
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shdoc/package.nix b/pkgs/by-name/sh/shdoc/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  # shdoc release already ships the tool built and runnable
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm555 shdoc -t $out/bin
> +    install -Dm444 contrib/shdoc.1 -t $out/share/man/man1

```suggestion
    installManPage contrib/shdoc.1
```
