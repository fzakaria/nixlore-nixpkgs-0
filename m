From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.aotriton: 0.9.2b -> 0.10b
Date: Thu, 04 Sep 2025 09:01:59 +0000
Message-ID: <439056.rc2321348798@nixpkgs.nixlore.dev>
In-Reply-To: <439056.patch.4f33cb46a894@nixpkgs.nixlore.dev>
References: <439056@nixpkgs.nixlore.dev> <439056.patch.4f33cb46a894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439056#discussion_r2321348798
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/aotriton/default.nix b/pkgs/development/rocm-modules/6/aotriton/default.nix
> @@ -2,226 +2,173 @@
> [...]
> +    triton
> +  ]);
> +
> +  patches = [
> +    # CMakeLists.txt: AOTRITON_INHERIT_SYSTEM_SITE_TRITON flag
> +    (fetchpatch {
> +      sha256 = "sha256-tBmjjhRJmLv3K6F2+4OcMuwf8dH7efPPECMQjh6QdUA=";
> +      url = "https://github.com/ROCm/aotriton/commit/9734c3e999c412a07d2b35671998650942b26ed4.patch";

minor nits:
- invert `url` and `sha256`
- `sha256` -> `hash`
