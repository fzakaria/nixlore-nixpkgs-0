From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jwtcat: init at 0-unstable-2022-10-15
Date: Mon, 16 Mar 2026 23:13:51 +0000
Message-ID: <498143.rc2943504021@nixpkgs.nixlore.dev>
In-Reply-To: <498143.patch.58a2e2f971cf@nixpkgs.nixlore.dev>
References: <498143@nixpkgs.nixlore.dev> <498143.patch.58a2e2f971cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498143#discussion_r2943504021
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jw/jwtcat/package.nix b/pkgs/by-name/jw/jwtcat/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    install -Dm755 jwtcat.py $out/bin/jwtcat
> +  '';
> +
> +  meta = {
> +    description = "A CPU-based JSON Web Token (JWT) cracker and - to some extent - scanner.";

```suggestion
    description = "CPU-based JSON Web Token cracker and scanner";
```
