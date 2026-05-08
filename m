From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Fri, 08 May 2026 20:28:21 +0000
Message-ID: <514876.rc3211153233@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.12538cf64146@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.12538cf64146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3211153233
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -0,0 +1,248 @@
> [...]
> +          lrs
> +          mathicgb
> +          msolve
> +          nauty
> +          normaliz
> +          openssl
> +          singular
> +          topcom

```suggestion
          _4ti2
          cohomcalg
          csdp
          gfan
          lrs
          msolve
          nauty
          normaliz
          R
          topcom
```

### `mathicgb`, `openssl`, `singular` -> drop
Does `M2` need these to be in `$PATH`? I think not, but I'm not completely sure about `mathicgb`.

### `R` -> add
Used by `RInterface.m2`. (Edit: Though now I'm not sure if we should be adding it here. Maybe it's the end user's responsibility to make sure they have `R` in their `$PATH` and `$R_LIBS_SITE` is as needed?)
