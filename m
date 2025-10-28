From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltspice: init at 24.1.10
Date: Tue, 28 Oct 2025 12:59:56 +0000
Message-ID: <453532.rc2469489895@nixpkgs.nixlore.dev>
In-Reply-To: <453532.patch.7942113f43d0@nixpkgs.nixlore.dev>
References: <453532@nixpkgs.nixlore.dev> <453532.patch.7942113f43d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453532#discussion_r2469489895
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lt/ltspice/package.nix b/pkgs/by-name/lt/ltspice/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    mkdir -p $out
> +    install -Dm644 ltspice.png $out/share/pixmaps/${finalAttrs.pname}.png
> +
> +    install -m755 -d $out/libexec/ltspice
> +    install -m755 *.exe $out/libexec/ltspice
> +    install -m655 *.zip $out/libexec/ltspice
> +
> +    install -Dm755 ltspice.sh $out/bin/${finalAttrs.pname}

```suggestion
    install -Dm755 ltspice.sh $out/bin/ltspice
```
