From: "philippschuetz" <philippschuetz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kobweb-cli: init at 0.9.21
Date: Mon, 03 Nov 2025 12:20:05 +0000
Message-ID: <452229.rc2486292670@nixpkgs.nixlore.dev>
In-Reply-To: <452229.rc2484927979@nixpkgs.nixlore.dev>
References: <452229@nixpkgs.nixlore.dev> <452229.rc2484927979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452229#discussion_r2486292670
X-GitHub-Login: philippschuetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kobweb-cli/package.nix b/pkgs/by-name/ko/kobweb-cli/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "kobweb-cli";
> +  version = "0.9.21";
> +
> +  src = fetchurl {
> +    url = "https://github.com/varabyte/kobweb-cli/releases/download/v${version}/kobweb-${version}.tar";
> +    sha256 = "sha256:0wy7jqzafr9w2d8l52ykqr5ify6xj029j7z3wv38sqc6zr7fvskp";
> +  };

Won't change, because I want to fetch the release instead of the source code.
