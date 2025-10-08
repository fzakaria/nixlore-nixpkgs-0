From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshp: init at v1.1.3
Date: Wed, 08 Oct 2025 00:12:22 +0000
Message-ID: <440151.rc2412217082@nixpkgs.nixlore.dev>
In-Reply-To: <440151.patch.9e6100da4881@nixpkgs.nixlore.dev>
References: <440151@nixpkgs.nixlore.dev> <440151.patch.9e6100da4881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440151#discussion_r2412217082
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sshp/package.nix b/pkgs/by-name/ss/sshp/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp sshp $out/bin/
> +
> +    mkdir -p $out/share/man/man1
> +    cp man/sshp.1 $out/share/man/man1/
> +  '';
> +

```suggestion

  passthru.updateScript = nix-update-script { };

```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates
