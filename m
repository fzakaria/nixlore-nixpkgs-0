From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pseudo: init at 1.9.8
Date: Fri, 10 Jul 2026 21:04:37 +0000
Message-ID: <536961.rc3561987728@nixpkgs.nixlore.dev>
In-Reply-To: <536961.patch.fd26d3bf9463@nixpkgs.nixlore.dev>
References: <536961@nixpkgs.nixlore.dev> <536961.patch.fd26d3bf9463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536961#discussion_r3561987728
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/pseudo/package.nix b/pkgs/by-name/ps/pseudo/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +
> +  installTargets = [
> +    "install-bin"
> +    "install-lib"
> +  ];
> +
> +  postInstall = ''
> +    install -Dm644 *.1 -t "$out/usr/share/man/man1"

```suggestion
    installManPage *.1
```
