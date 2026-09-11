From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonshine: modernize package
Date: Fri, 11 Sep 2026 12:47:13 +0000
Message-ID: <560431.rc3989247535@nixpkgs.nixlore.dev>
In-Reply-To: <560431.patch.6f5d02d92082@nixpkgs.nixlore.dev>
References: <560431@nixpkgs.nixlore.dev> <560431.patch.6f5d02d92082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560431#discussion_r3989247535
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonshine/package.nix b/pkgs/by-name/mo/moonshine/package.nix
> @@ -38,79 +42,83 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    for artifact in \
> +      $out/bin/moonshine \
> +      $out/bin/moonshine-bench \
> +      $out/lib/libmoonshine_wsi.so
> +    do
> +      test -f "$artifact"
> +    done
> +

```suggestion
```
