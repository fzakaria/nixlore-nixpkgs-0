From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crun-krun: init at 1.22
Date: Fri, 01 Aug 2025 04:23:35 +0000
Message-ID: <427259.rc2246865246@nixpkgs.nixlore.dev>
In-Reply-To: <427259.patch.11a04de7edb4@nixpkgs.nixlore.dev>
References: <427259@nixpkgs.nixlore.dev> <427259.patch.11a04de7edb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427259#discussion_r2246865246
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crun-krun/package.nix b/pkgs/by-name/cr/crun-krun/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +      --prefix=$out \
> +      --enable-shared \
> +      --enable-dynamic \
> +      --with-libkrun
> +
> +    runHook postConfigure
> +  '';
> +

```suggestion

  passthru.updateScript = nix-update-script { };
  passthru.tests = { inherit (nixosTests) podman; };

```
