From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gccrs, gcobol, ga68: improve support and package
Date: Sun, 19 Apr 2026 10:59:54 +0000
Message-ID: <507407.rc3106714226@nixpkgs.nixlore.dev>
In-Reply-To: <507407.patch.1dc67a2ba78d@nixpkgs.nixlore.dev>
References: <507407@nixpkgs.nixlore.dev> <507407.patch.1dc67a2ba78d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507407#discussion_r3106714226
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4128,6 +4128,56 @@ with pkgs;
> [...]
> +      langC = true;
> +      langJit = true;
> +      langCobol = true;
> +      profiledCompiler = false;
> +    }
> +  );
> +
> +  # Cannot override gcc.cc, as this is built at an earlier stage, which

```suggestion
  # Cannot override gcc.cc, as this is built in an earlier stdenv bootstrapping stage (in the native case), which
```
