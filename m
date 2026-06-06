From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: 20260107.1 -> 20260526.0
Date: Sat, 06 Jun 2026 21:19:35 +0000
Message-ID: <528855.rc3368252351@nixpkgs.nixlore.dev>
In-Reply-To: <528855.patch.fd91849a77c2@nixpkgs.nixlore.dev>
References: <528855@nixpkgs.nixlore.dev> <528855.patch.fd91849a77c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528855#discussion_r3368252351
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ab/abseil-cpp_202605/package.nix b/pkgs/by-name/ab/abseil-cpp_202605/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  gtest,
> +  static ? stdenv.hostPlatform.isStatic,
> +  cxxStandard ? null,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "abseil-cpp";
> +  version = "20260526.0";

```suggestion
  version = "20260526.0";
  __structuredAttrs = true;
```
We progressively enable it for all new packages.
