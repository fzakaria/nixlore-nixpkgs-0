From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc/fixed-point-arguments: add an example of wrapping with transformDrv and miscelaneous fixes
Date: Fri, 03 Jul 2026 12:38:01 +0000
Message-ID: <537881.rc3519883099@nixpkgs.nixlore.dev>
In-Reply-To: <537881.patch.1c8c1cc2a796@nixpkgs.nixlore.dev>
References: <537881@nixpkgs.nixlore.dev> <537881.patch.1c8c1cc2a796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537881#discussion_r3519883099
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fixed-point-arguments.chapter.md b/doc/build-helpers/fixed-point-arguments.chapter.md
> @@ -65,3 +74,72 @@ To apply extra changes to the result derivation, pass `transformDrv` to `lib.ext
> [...]
> +
> +For example, `buildPythonPackage` uses `lib.extendMkDerivation`'s `transformDrv` to apply `toPythonModule` to the result derivation.
> +
> +Another classic scenario of using `transformDrv` is when a build helper constructs an inner derivation using the arguments it takes and then builds a wrapper derivation around it:
> +
> +:::{.example #ex-build-helpers-extendMkDerivation-transformDrv-wrapper}
> +
> +# Example `fetchConfiguredExample` using `lib.extendMkDerivation`'s `transformDrv` to wrap the constructed FOD

Something non-technical like

```suggestion
# Define a custom buildHelper that downloads and builds
```

Avoid terms like `fetchConfiguredExample` `lib.extendMkDerivation` `transformDrv` `FOD` in headings.
Assume the user doesn't know them. They are just noise in the title.
