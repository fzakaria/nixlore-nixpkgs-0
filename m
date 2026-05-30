From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs-lib/formats: reimplement toml.generate with Rust
Date: Sat, 30 May 2026 02:22:25 +0000
Message-ID: <513796.rc3327880304@nixpkgs.nixlore.dev>
In-Reply-To: <513796.rc3327460403@nixpkgs.nixlore.dev>
References: <513796@nixpkgs.nixlore.dev> <513796.rc3327460403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513796#discussion_r3327880304
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/json2x/package.nix b/pkgs/pkgs-lib/formats/json2x/package.nix
> @@ -0,0 +1,19 @@
> +{
> +  lib,
> +  rustPlatform,
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "json2x";
> +  version = "0.1.0";

I left them hardcoded since I don't expect them to ever change
