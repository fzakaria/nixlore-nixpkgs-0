From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picoscope: 7.1.46-1r4685 -> 7.2.6.7136
Date: Mon, 29 Sep 2025 16:52:52 +0000
Message-ID: <446030.rc2388624886@nixpkgs.nixlore.dev>
In-Reply-To: <446030.rc2388614287@nixpkgs.nixlore.dev>
References: <446030@nixpkgs.nixlore.dev> <446030.rc2388614287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446030#discussion_r2388624886
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picoscope/package.nix b/pkgs/by-name/pi/picoscope/package.nix
> @@ -1,154 +1,103 @@
> [...]
> -  gtk3-x11,
> -  callPackage,
> +  makeWrapper,
> +  openssl,
> +  patchelf,
> +  stdenv,
> +  systemdMinimal,
> +  tbb,

fixed in https://github.com/NixOS/nixpkgs/pull/447232
