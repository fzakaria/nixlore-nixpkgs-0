From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.aotriton: 0.9.2b -> 0.10b
Date: Thu, 04 Sep 2025 09:01:19 +0000
Message-ID: <439056.rc2321347202@nixpkgs.nixlore.dev>
In-Reply-To: <439056.patch.4f33cb46a894@nixpkgs.nixlore.dev>
References: <439056@nixpkgs.nixlore.dev> <439056.patch.4f33cb46a894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439056#discussion_r2321347202
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/aotriton/default.nix b/pkgs/development/rocm-modules/6/aotriton/default.nix
> @@ -2,226 +2,173 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "aotriton";
> +  version = "0.10b";
> +
> +  src = fetchFromGitHub {
> +    owner = "ROCm";
> +    repo = "aotriton";
> +    rev = "${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```
