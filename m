From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Tue, 12 May 2026 13:21:38 +0000
Message-ID: <514876.rc3226707364@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.9154ee9bcc56@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.9154ee9bcc56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3226707364
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cohomcalg/package.nix b/pkgs/by-name/co/cohomcalg/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    ./fix-compilers.patch
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 bin/cohomcalg $out/bin/cohomcalg

```suggestion
    install -D bin/cohomcalg $out/bin/cohomcalg
```
