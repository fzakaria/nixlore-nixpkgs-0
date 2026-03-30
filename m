From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Mon, 30 Mar 2026 23:54:04 +0000
Message-ID: <497465.rc3012737228@nixpkgs.nixlore.dev>
In-Reply-To: <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3012737228
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,238 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/libexec/t3code/apps/{desktop,server}
> +    cp -R --no-preserve=mode node_modules $out/libexec/t3code
> +    cp -R --no-preserve=mode apps/server/{node_modules,dist} $out/libexec/t3code/apps/server
> +    cp -R --no-preserve=mode apps/desktop/{node_modules,dist-electron} $out/libexec/t3code/apps/desktop
> +
> +    install -Dm644 assets/prod/black-universal-1024.png \

```suggestion
    install -Dm444 assets/prod/black-universal-1024.png \
```
