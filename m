From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] esphome: 2026.6.5 -> 2026.8.0
Date: Fri, 14 Aug 2026 10:23:42 +0000
Message-ID: <549709.rc3782920587@nixpkgs.nixlore.dev>
In-Reply-To: <549709.patch.d2ae6a556bde@nixpkgs.nixlore.dev>
References: <549709@nixpkgs.nixlore.dev> <549709.patch.d2ae6a556bde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549709#discussion_r3782920587
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esphome-device-builder/frontend.nix b/pkgs/by-name/es/esphome-device-builder/frontend.nix
> @@ -20,26 +21,28 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    hash = "sha256-gsB3OzMiIvAB2GHgVCHNAy5qTbQi0mc1CqDUelVr5/E=";
>    };
>  
> -  npmDeps = fetchNpmDeps {
> -    inherit (finalAttrs) src;
> -    hash = "sha256-JDpUk/aEgPpx8X2AuPlm7rCpvfOX0vfLHpSDlBRN/5o=";
> +  pnpmDeps = fetchPnpmDeps {
> +    inherit (finalAttrs) pname src;

```
    inherit pnpm;
```
