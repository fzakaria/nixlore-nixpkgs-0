From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghdump: init at 0.1.1
Date: Sat, 02 May 2026 17:20:17 +0000
Message-ID: <514104.rc3176962925@nixpkgs.nixlore.dev>
In-Reply-To: <514104.rc3166414815@nixpkgs.nixlore.dev>
References: <514104@nixpkgs.nixlore.dev> <514104.rc3166414815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514104#discussion_r3176962925
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghdump/package.nix b/pkgs/by-name/gh/ghdump/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  versionCheckHook,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "ghdump";
> +  version = "0.1.1";
> +  __structuredAttrs = true;

Just FYI, looks like `strictDeps` is enabled by default for `buildRustPackage`: https://github.com/NixOS/nixpkgs/pull/515890#discussion_r3176823993 and https://github.com/NixOS/nixpkgs/blob/b7be6a78aea27ec6ad819d9ce6996fcaea56705b/pkgs/build-support/rust/build-rust-package/default.nix#L175
