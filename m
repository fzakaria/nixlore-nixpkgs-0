From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tt-umd: init 0.9.6
Date: Wed, 06 May 2026 22:56:35 +0000
Message-ID: <494239.rc3198007786@nixpkgs.nixlore.dev>
In-Reply-To: <494239.patch.d4e7b4faabbd@nixpkgs.nixlore.dev>
References: <494239@nixpkgs.nixlore.dev> <494239.patch.d4e7b4faabbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494239#discussion_r3198007786
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt-umd/package.nix b/pkgs/by-name/tt/tt-umd/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +  tt-logger,
> +  cxxopts,
> +  nanobind,
> +  hwloc,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "tt-umd";
> +  version = "0.9.3";

```suggestion
  version = "0.9.3";
  __structuredAttrs = true;
  strictDeps = true;
```
