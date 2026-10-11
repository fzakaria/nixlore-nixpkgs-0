From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rocmPackages: 7.2.3 -> 7.2.4
Date: Sun, 11 Oct 2026 12:32:43 +0000
Message-ID: <572764.rc4241577022@nixpkgs.nixlore.dev>
In-Reply-To: <572764.patch.a1f37187acd9@nixpkgs.nixlore.dev>
References: <572764@nixpkgs.nixlore.dev> <572764.patch.a1f37187acd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572764#discussion_r4241577022
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/rocprofiler-sdk/default.nix b/pkgs/development/rocm-modules/rocprofiler-sdk/default.nix
> @@ -102,52 +102,48 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      # is too invasive (40 files + new abseil submodule) to backport.
>      ./0009-rocprofiler-sdk-guard-ompt-auto-start.patch
> -
> -    # fmt v12.2.0 changed the structure of fmt/core.h, so this switches uses of
> -    # fmt/core.h to fmt/format.h. backport of the relevant parts of
> -    # https://github.com/ROCm/rocm-systems/commit/e2f588592ecfb0653ed5b3078753186325adf70a
> -    # as upstream has changed significantly since 7.2.3.
> -    ./0010-fmt-12.2.0-format.h.patch

Part of https://github.com/NixOS/nixpkgs/pull/572764/changes#diff-0d3f75ee3332800b9e0291fff3cc593b9faa07d5631f923914985cbcf77523f3
