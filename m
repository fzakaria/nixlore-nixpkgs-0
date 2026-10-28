From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tine-outliner: init at 0.8.1
Date: Wed, 28 Oct 2026 11:02:29 +0000
Message-ID: <579655.rc4399769429@nixpkgs.nixlore.dev>
In-Reply-To: <579655.rc4390811211@nixpkgs.nixlore.dev>
References: <579655@nixpkgs.nixlore.dev> <579655.rc4390811211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579655#discussion_r4399769429
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tine/package.nix b/pkgs/by-name/ti/tine/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  cargo-tauri,
> +  nodejs,
> +  npmHooks,
> +  pkg-config,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "tine";

No, keep the binary name `tine`
