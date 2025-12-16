From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cavasik: init at 3.2.0
Date: Tue, 16 Dec 2025 13:46:16 +0000
Message-ID: <470887.rc2623349228@nixpkgs.nixlore.dev>
In-Reply-To: <470887.patch.4bdef930ac56@nixpkgs.nixlore.dev>
References: <470887@nixpkgs.nixlore.dev> <470887.patch.4bdef930ac56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470887#discussion_r2623349228
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cavasik/package.nix b/pkgs/by-name/ca/cavasik/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    substituteInPlace $out/share/applications/io.github.TheWisker.Cavasik.desktop \
> +      --replace-fail "Exec=cavasik" "Exec=$out/bin/cavasik"
> +  '';
> +

```suggestion
```

https://github.com/NixOS/nixpkgs/issues/308324
