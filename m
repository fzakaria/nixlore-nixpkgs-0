From: "avhb" <avhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filen-cli-rs: init at 0.2.7
Date: Mon, 28 Sep 2026 14:37:06 +0000
Message-ID: <545467.rc4123439512@nixpkgs.nixlore.dev>
In-Reply-To: <545467.rc4059343376@nixpkgs.nixlore.dev>
References: <545467@nixpkgs.nixlore.dev> <545467.rc4059343376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545467#discussion_r4123439512
X-GitHub-Login: avhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filen-cli-rs/package.nix b/pkgs/by-name/fi/filen-cli-rs/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    "x86_64-darwin" = fetchurl {
> +      url = "https://github.com/FilenCloudDienste/filen-cli-releases/releases/download/${version}/filen-cli-${version}-x86_64-apple-darwin";
> +      hash = "sha256-dD2smdtJKK+fmZ8dI7w794tqDE6jiMuRqAr/p2ThdU8=";
> +    };
> +  };
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "filen-cli-rs";

no we don't need bin version anymore, I think build from source is cleaner, tx! approved your PR, be sure to post your pr on the community forum to get the maintainers to review it
