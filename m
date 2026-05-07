From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Thu, 07 May 2026 16:43:56 +0000
Message-ID: <514876.rc3203149739@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.e3cdda3f3fdd@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.e3cdda3f3fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3203149739
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mathicgb/package.nix b/pkgs/by-name/ma/mathicgb/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    description = "Program for computing Groebner basis and signature Grobner bases";
> +    longDescription = ''
> +      Mathicgb is a program for computing Groebner basis and signature Grobner
> +      bases. Mathicgb is based on the fast data structures from mathic.
> +    '';
> +    homepage = "https://github.com/Macaulay2/mathicgb";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [ coolcuber ];

```suggestion
    maintainers = with lib.maintainers; [ coolcuber ];
    mainProgram = "mgb";
```
