From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector-blf: init at 2.4.2
Date: Fri, 14 Aug 2026 06:11:41 +0000
Message-ID: <551146.rc3781501996@nixpkgs.nixlore.dev>
In-Reply-To: <551146.patch.5190a5acb04e@nixpkgs.nixlore.dev>
References: <551146@nixpkgs.nixlore.dev> <551146.patch.5190a5acb04e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551146#discussion_r3781501996
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vector-blf/package.nix b/pkgs/by-name/ve/vector-blf/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  doCheck = true;
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  meta = {
> +    description = "This is a library to access Binary Log File (BLF) files from Vector Informatik";

1. according to [the docs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes), `meta.description` must "* Not start with the definite or an indefinite article."
2. I personally think `meta.description` should mainly reflect *what* it is, rather than where it's coming from, that's why I suggest removing the last part

```suggestion
    description = "Library to access Binary Log File (BLF) files";
```
