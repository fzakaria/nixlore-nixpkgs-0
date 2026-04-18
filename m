From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gexiv2_0_16: init at 0.16.0
Date: Sat, 18 Apr 2026 15:29:20 +0000
Message-ID: <502190.rc3105400219@nixpkgs.nixlore.dev>
In-Reply-To: <502190.patch.39b022f8e77f@nixpkgs.nixlore.dev>
References: <502190@nixpkgs.nixlore.dev> <502190.patch.39b022f8e77f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502190#discussion_r3105400219
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gexiv2_0_16/package.nix b/pkgs/by-name/ge/gexiv2_0_16/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  outputs = [
> +    "out"
> +    "dev"
> +    "devdoc"
> +  ];
> +
> +  src = fetchurl {
> +    url = "mirror://gnome/sources/gexiv2/${lib.versions.majorMinor version}/gexiv2-${version}.tar.xz";

```suggestion
    url = "mirror://gnome/sources/gexiv2/${lib.versions.majorMinor version}/gexiv2-${finalAttrs.version}.tar.xz";
```
you will need to update some attributes
