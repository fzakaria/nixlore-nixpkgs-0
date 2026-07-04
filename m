From: "aln730" <aln730@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freqle: init at 0.1.0
Date: Sat, 04 Jul 2026 03:38:41 +0000
Message-ID: <538294.rc3522502076@nixpkgs.nixlore.dev>
In-Reply-To: <538294.patch.f40e1287c318@nixpkgs.nixlore.dev>
References: <538294@nixpkgs.nixlore.dev> <538294.patch.f40e1287c318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538294#discussion_r3522502076
X-GitHub-Login: aln730
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freqle/package.nix b/pkgs/by-name/fr/freqle/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +  lib,
> +  rustPlatform,
> +  fetchCrate,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "freqle";
> +  version = "0.1.0";

```suggestion
  pname = "freqle";
  version = "0.1.0";
  __structuredAttrs = true;
```
