From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntpsec: init at 1.2.5
Date: Wed, 16 Sep 2026 18:43:42 +0000
Message-ID: <563253.rc4029560926@nixpkgs.nixlore.dev>
In-Reply-To: <563253.patch.a872dc50200d@nixpkgs.nixlore.dev>
References: <563253@nixpkgs.nixlore.dev> <563253.patch.a872dc50200d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563253#discussion_r4029560926
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntpsec/package.nix b/pkgs/by-name/nt/ntpsec/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +      lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version
> +    }/NEWS.adoc";
> +    license = with lib.licenses; [
> +      bsd2
> +      isc
> +      cc-by-40
> +      hpnd
> +    ];

one last nit:

```suggestion
    license = with lib.licenses; [
      asl20
      beerware
      bsd2
      bsd3
      bsdOriginal
      cc-by-40
      isc
      mit
      ntp
    ];
```

per https://gitlab.com/NTPsec/ntpsec/-/tree/NTPsec_1_2_5/LICENSES?ref_type=tags

otherwise lgtm
