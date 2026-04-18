From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gexiv2_0_16: init at 0.16.0
Date: Sat, 18 Apr 2026 15:28:44 +0000
Message-ID: <502190.rc3105399543@nixpkgs.nixlore.dev>
In-Reply-To: <502190.patch.39b022f8e77f@nixpkgs.nixlore.dev>
References: <502190@nixpkgs.nixlore.dev> <502190.patch.39b022f8e77f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502190#discussion_r3105399543
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gexiv2_0_16/package.nix b/pkgs/by-name/ge/gexiv2_0_16/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  glib,
> +  gobject-introspection,
> +  vala,
> +  gi-docgen,
> +  python3,
> +}:
> +
> +stdenv.mkDerivation rec {

please use the [finalAtts pattern](https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes) :)
```suggestion
stdenv.mkDerivation (finalAttrs: {
```
