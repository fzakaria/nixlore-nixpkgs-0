From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netgen-vlsi: init at 1.5.314
Date: Fri, 09 Jan 2026 11:35:20 +0000
Message-ID: <477797.rc2675855060@nixpkgs.nixlore.dev>
In-Reply-To: <477797.patch.2becf50c5f40@nixpkgs.nixlore.dev>
References: <477797@nixpkgs.nixlore.dev> <477797.patch.2becf50c5f40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477797#discussion_r2675855060
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netgen-vlsi/package.nix b/pkgs/by-name/ne/netgen-vlsi/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "RTimothyEdwards";
> +    repo = "netgen";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-EnSCyoVPk1GWE15+x8cZeZqNkMQTO6rVgAJ58Ix47xc=";
> +  };
> +

See [documentation](https://github.com/NixOS/nixpkgs/blob/55f2508c78a76f1d135c1ff08d456dee3af744b0/doc/stdenv/stdenv.chapter.md#strictdeps-var-stdenv-strictdeps):

```suggestion

  strictDeps = true;

```
