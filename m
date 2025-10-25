From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltspice: init at 24.1.10
Date: Sat, 25 Oct 2025 09:07:27 +0000
Message-ID: <453532.rc2462681189@nixpkgs.nixlore.dev>
In-Reply-To: <453532.patch.7942113f43d0@nixpkgs.nixlore.dev>
References: <453532@nixpkgs.nixlore.dev> <453532.patch.7942113f43d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453532#discussion_r2462681189
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lt/ltspice/package.nix b/pkgs/by-name/lt/ltspice/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out
> +    install -Dm644 ltspice.png $out/share/pixmaps/${finalAttrs.name}.png
> +
> +    install -m755 -d $out/libexec/

```suggestion
    install -m755 -d $out/libexec/ltspice/
```
