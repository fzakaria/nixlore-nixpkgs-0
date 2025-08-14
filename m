From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igs-client: init at 0-unstable-2025-07-14
Date: Thu, 14 Aug 2025 00:50:31 +0000
Message-ID: <431563.rc2274954434@nixpkgs.nixlore.dev>
In-Reply-To: <431563.patch.eb35de5aa898@nixpkgs.nixlore.dev>
References: <431563@nixpkgs.nixlore.dev> <431563.patch.eb35de5aa898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431563#discussion_r2274954434
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/igs-client/package.nix b/pkgs/by-name/ig/igs-client/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share/igs-client
> +    cp -r ./* $out/share/igs-client
> +
> +    install -Dm644 $src/assets/pandanet.png $out/share/icons/hicolor/32x32/apps/igs-client.png

```suggestion
    install -Dm644 $src/assets/pandanet.png $out/share/icons/hicolor/32x32/apps/igs-client.png

    cp -r . $out/share/igs-client
```

Cleanup
