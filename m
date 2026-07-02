From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iqmol: init at 3.2.2
Date: Thu, 02 Jul 2026 19:30:05 +0000
Message-ID: <522151.rc3515635338@nixpkgs.nixlore.dev>
In-Reply-To: <522151.patch.3dc972d899e4@nixpkgs.nixlore.dev>
References: <522151@nixpkgs.nixlore.dev> <522151.patch.3dc972d899e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522151#discussion_r3515635338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/iq/iqmol/package.nix b/pkgs/by-name/iq/iqmol/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +      );
> +    in
> +    ''
> +      substituteInPlace CMakeLists.txt \
> +        --replace-fail "-static-libgcc -static-libstdc++" ""
> +
> +       substituteInPlace CMakeLists.txt \
> +         --replace-fail "/usr/include/openbabel3" "${openbabel}/include/openbabel3" \

```suggestion
        --replace-fail "-static-libgcc -static-libstdc++" "" \
        --replace-fail "/usr/include/openbabel3" "${openbabel}/include/openbabel3" \
```
