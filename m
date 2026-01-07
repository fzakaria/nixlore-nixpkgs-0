From: "MaxWipfli" <MaxWipfli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] treewide: prepare Rust packages for structuredAttrs by putting RUSTFLAGS in env
Date: Wed, 07 Jan 2026 16:25:50 +0000
Message-ID: <475545.rc2669133506@nixpkgs.nixlore.dev>
In-Reply-To: <475545.patch.ef55e0656664@nixpkgs.nixlore.dev>
References: <475545@nixpkgs.nixlore.dev> <475545.patch.ef55e0656664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475545#discussion_r2669133506
X-GitHub-Login: MaxWipfli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tokio-console/package.nix b/pkgs/by-name/to/tokio-console/package.nix
> @@ -28,13 +28,13 @@ rustPlatform.buildRustPackage rec {
> [...]
>    checkFlags = [
>      # tests depend upon git repository at test execution time
> -    "--skip bootstrap"
> -    "--skip config::tests::args_example_changed"
> -    "--skip config::tests::toml_example_changed"
> +    "--skip=bootstrap"
> +    "--skip=config::tests::args_example_changed"
> +    "--skip=config::tests::toml_example_changed"

Same here, is this change required/correct?
