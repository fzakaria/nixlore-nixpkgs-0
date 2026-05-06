From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Wed, 06 May 2026 20:48:32 +0000
Message-ID: <514876.rc3197405871@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.e3cdda3f3fdd@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.e3cdda3f3fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3197405871
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mathicgb/package.nix b/pkgs/by-name/ma/mathicgb/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  ];
> +
> +  preConfigure = "./autogen.sh";
> +
> +  enableParallelBuilding = true;
> +
> +  meta = {
> +    description = "Program for computing Groebner basis and signature Grobner bases.";

```suggestion
    description = "Program for computing Groebner basis and signature Grobner bases";
```
