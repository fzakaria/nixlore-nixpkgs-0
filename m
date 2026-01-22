From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] watchman: 2025.10.13.00 -> 2026.01.19.00
Date: Thu, 22 Jan 2026 04:59:41 +0000
Message-ID: <481833.rc2715308315@nixpkgs.nixlore.dev>
In-Reply-To: <481833.patch.8c8e5e886df7@nixpkgs.nixlore.dev>
References: <481833@nixpkgs.nixlore.dev> <481833.patch.8c8e5e886df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481833#discussion_r2715308315
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mv/mvfst/package.nix b/pkgs/by-name/mv/mvfst/package.nix
> @@ -95,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
>    postPatch = ''
>      # Make sure the libraries the `tperf` binary uses are installed.
>      printf 'install(TARGETS mvfst_test_utils)\n' >> quic/common/test/CMakeLists.txt
> -    printf 'install(TARGETS mvfst_dsr_backend)\n' >> quic/dsr/CMakeLists.txt
> +    # quic/dsr was removed in 2026.01.19.00, so mvfst_dsr_backend install is no longer needed

No need for the obsolete comment here:

```suggestion
```
