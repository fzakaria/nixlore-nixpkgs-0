From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mise: 2026.8.6 -> 2026.9.18
Date: Tue, 29 Sep 2026 15:39:59 +0000
Message-ID: <565961.rc4135384779@nixpkgs.nixlore.dev>
In-Reply-To: <565961.rc4115324575@nixpkgs.nixlore.dev>
References: <565961@nixpkgs.nixlore.dev> <565961.rc4115324575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565961#discussion_r4135384779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
> @@ -74,33 +88,87 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    "system::defaults::tests::test_patch_native_round_trip_and_preflight"
> +    "--skip"
> +    "system::defaults::tests::test_sandboxed_round_trip_writes_container"
> +    # sandbox-exec is unavailable in the sandbox
> +    "--skip"
> +    "sandbox::macos::tests::"
> +    "--skip"
> +    "cmd::tests::test_macos_sandbox_preserves_piped_stdin"

sigh...
