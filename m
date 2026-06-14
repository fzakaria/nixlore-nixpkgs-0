From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bloody-mouse-fix: init at 1.1
Date: Sun, 14 Jun 2026 14:45:46 +0000
Message-ID: <531667.rc3409710927@nixpkgs.nixlore.dev>
In-Reply-To: <531667.patch.2f63a12254d8@nixpkgs.nixlore.dev>
References: <531667@nixpkgs.nixlore.dev> <531667.patch.2f63a12254d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531667#discussion_r3409710927
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bloody-mouse-fix/package.nix b/pkgs/by-name/bl/bloody-mouse-fix/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +, rustPlatform
> +, fetchFromGitHub
> +, pkg-config
> +, udev
> +, libevdev
> +}:
> +
> +rustPlatform.buildRustPackage rec {

fixed-point attrs are more desireable, when supported (Rust builder does support them)

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
