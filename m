From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshp: init at 1.1.4
Date: Fri, 22 May 2026 23:39:19 +0000
Message-ID: <516412.rc3291634796@nixpkgs.nixlore.dev>
In-Reply-To: <516412.patch.5e51996eaa2f@nixpkgs.nixlore.dev>
References: <516412@nixpkgs.nixlore.dev> <516412.patch.5e51996eaa2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516412#discussion_r3291634796
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sshp/package.nix b/pkgs/by-name/ss/sshp/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp sshp $out/bin/
> +
> +    mkdir -p $man/share/man/man1
> +    cp man/sshp.1 $man/share/man/man1/

```suggestion
    installManPage sshp.1
```
