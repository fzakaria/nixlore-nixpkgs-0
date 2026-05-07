From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Thu, 07 May 2026 15:53:49 +0000
Message-ID: <514876.rc3202826831@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.9154ee9bcc56@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.9154ee9bcc56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3202826831
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cohomcalg/package.nix b/pkgs/by-name/co/cohomcalg/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    mv bin $out/bin
> +  '';
> +
> +  meta = {
> +    description = "Software package for computation of sheaf cohomologies for line bundles on toric varieties";
> +    homepage = "https://github.com/BenjaminJurke/cohomCalg";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ coolcuber ];

```suggestion
    maintainers = with lib.maintainers; [ coolcuber ];
    mainProgram = "cohomcalg";
```
It's a good idea to specify `meta.mainProgram` where it makes sense.
