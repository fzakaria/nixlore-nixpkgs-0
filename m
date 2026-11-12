From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: 0.42.0 -> 0.43.1
Date: Thu, 12 Nov 2026 14:47:35 +0000
Message-ID: <587092.rc4551971831@nixpkgs.nixlore.dev>
In-Reply-To: <587092.patch.2e6fd4095f7d@nixpkgs.nixlore.dev>
References: <587092@nixpkgs.nixlore.dev> <587092.patch.2e6fd4095f7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587092#discussion_r4551971831
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
> @@ -99,7 +99,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    # When web_viewer is compiled, the wasm webviewer first needs to be built
>    # If this doesn't exist, the build will fail. More information: https://github.com/rerun-io/rerun/issues/6028
> -  # The command is taken from https://github.com/rerun-io/rerun/blob/0.42.0/pixi.toml#L231
> +  # The command is taken from https://github.com/rerun-io/rerun/blob/0.43.1/pixi.toml#L231

I'd rather keep the oldest valid URL but 👌🏿
