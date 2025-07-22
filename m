From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hayabusa-sec: init at 3.3.0-unstable-2025-07-17
Date: Tue, 22 Jul 2025 13:28:52 +0000
Message-ID: <427422.rc2222541434@nixpkgs.nixlore.dev>
In-Reply-To: <427422.patch.a3fbf2c805b3@nixpkgs.nixlore.dev>
References: <427422@nixpkgs.nixlore.dev> <427422.patch.a3fbf2c805b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427422#discussion_r2222541434
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hayabusa-sec/package.nix b/pkgs/by-name/ha/hayabusa-sec/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-wcH1Ron5Zx2ypWyaW0z7L9rCanAcosvpPQnP60qbvWQ=";
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    perl
> +    bash

Bash is already a part of stdenv, why adding here? for cross builds?
