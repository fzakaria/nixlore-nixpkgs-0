From: "Holiu618" <Holiu618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciipat: init at 1.7.0
Date: Tue, 27 Oct 2026 16:52:27 +0000
Message-ID: <578155.rc4391600469@nixpkgs.nixlore.dev>
In-Reply-To: <578155.patch.c6a239a6ba0a@nixpkgs.nixlore.dev>
References: <578155@nixpkgs.nixlore.dev> <578155.patch.c6a239a6ba0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578155#discussion_r4391600469
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asciipat/package.nix b/pkgs/by-name/as/asciipat/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  libxi,
> +  libpulseaudio,
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "asciipat";
> +  version = "1.7";

"[add CMake](https://github.com/msokalski/ascii-patrol/commit/cfe0400148866573f2b301b49c950dcc0d58a701)" commit is after 1.7 tag, so version 1.7 doesn't have CMakeLists and can't be built with CMake. this should either use master branch or stick with 1.7 without CMake.
