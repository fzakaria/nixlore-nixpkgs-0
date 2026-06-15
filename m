From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crash-utility: init at 9.0.2
Date: Mon, 15 Jun 2026 04:06:03 +0000
Message-ID: <531858.rc3410978132@nixpkgs.nixlore.dev>
In-Reply-To: <531858.patch.1c0f094ea2cd@nixpkgs.nixlore.dev>
References: <531858@nixpkgs.nixlore.dev> <531858.patch.1c0f094ea2cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531858#discussion_r3410978132
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crash-utility/package.nix b/pkgs/by-name/cr/crash-utility/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "crash-utility";
> +  version = "9.0.2";
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchurl {

Please use [`fetchFromGitHub`](https://nixos.org/manual/nixpkgs/unstable/#fetchfromgithub) instead.
