From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clock-rs: 0.1.216 -> 0.2.0
Date: Sat, 02 May 2026 15:23:07 +0000
Message-ID: <515890.rc3176823993@nixpkgs.nixlore.dev>
In-Reply-To: <515890.rc3176817217@nixpkgs.nixlore.dev>
References: <515890@nixpkgs.nixlore.dev> <515890.rc3176817217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515890#discussion_r3176823993
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clock-rs/package.nix b/pkgs/by-name/cl/clock-rs/package.nix
> @@ -6,16 +6,16 @@
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "clock-rs";
> -  version = "0.1.216";
> +  version = "0.2.0";

isn't `strictDeps` enabled by default with `buildRustPackage`? https://github.com/NixOS/nixpkgs/blob/b7be6a78aea27ec6ad819d9ce6996fcaea56705b/pkgs/build-support/rust/build-rust-package/default.nix#L175
