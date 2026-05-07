From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Thu, 07 May 2026 16:22:57 +0000
Message-ID: <514876.rc3203011330@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.1dba638e858f@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.1dba638e858f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3203011330
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frobby/package.nix b/pkgs/by-name/fr/frobby/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +      large numbers. Frobby is also able to translate between formats that can
> +      be used with several different computer systems, such as Macaulay2,
> +      Monos, 4ti2, CoCoA4 and Singular. Thus Frobby can be used with any of
> +      those systems.
> +    '';
> +    homepage = "https://github.com/Macaulay2/frobby";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [ coolcuber ];

```suggestion
    maintainers = with lib.maintainers; [ coolcuber ];
    mainProgram = "frobby";
```
