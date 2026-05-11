From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zagel: init at 0.3.0
Date: Mon, 11 May 2026 16:18:09 +0000
Message-ID: <493906.rc3220439654@nixpkgs.nixlore.dev>
In-Reply-To: <493906.patch.9ea937e10c40@nixpkgs.nixlore.dev>
References: <493906@nixpkgs.nixlore.dev> <493906.patch.9ea937e10c40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493906#discussion_r3220439654
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zagel/package.nix b/pkgs/by-name/za/zagel/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  wayland,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "zagel";
> +  version = "0.3.0";
> +
> +  src = fetchurl {

Please use [`fetchFromGitHub`](https://nixos.org/manual/nixpkgs/unstable/#fetchfromgithub) instead.
