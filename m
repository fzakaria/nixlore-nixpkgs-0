From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dgraph: add known vulnerability CVE-2026-142181
Date: Thu, 10 Dec 2026 22:49:17 +0000
Message-ID: <600027.rc4880447925@nixpkgs.nixlore.dev>
In-Reply-To: <600027.patch.30de79ff4e4a@nixpkgs.nixlore.dev>
References: <600027@nixpkgs.nixlore.dev> <600027.patch.30de79ff4e4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600027#discussion_r4880447925
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210224917.cF8YSupEiB22Vvxhc7F7HrZe7HbVGjHUWP2rwjp_Hro@z>

> diff --git a/pkgs/by-name/dg/dgraph/package.nix b/pkgs/by-name/dg/dgraph/package.nix
> @@ -58,5 +58,10 @@ buildGoModule (finalAttrs: {
>      # Apache 2.0 because we use only build "oss"
>      license = lib.licenses.asl20;
>      mainProgram = "dgraph";
> +
> +    # https://github.com/nixos/nixpkgs/issues/599312
> +    knownVulnerabilities = [
> +      "CVE-2026-142181"

```suggestion
    knownVulnerabilities = [
      # https://github.com/nixos/nixpkgs/issues/599312
      "CVE-2026-142181"
```

Turbo nit
