From: "gnuvalerie" <gnuvalerie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitchrevived: init
Date: Wed, 19 Nov 2025 18:06:50 +0000
Message-ID: <463239.rc2543061509@nixpkgs.nixlore.dev>
In-Reply-To: <463239.rc2542972818@nixpkgs.nixlore.dev>
References: <463239@nixpkgs.nixlore.dev> <463239.rc2542972818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463239#discussion_r2543061509
X-GitHub-Login: gnuvalerie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nitchrevived/package.nix b/pkgs/by-name/ni/nitchrevived/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "nitchrevived";
> +  version = "0.1.7.3";
> +
> +  src = fetchurl {
> +    url = "https://github.com/gnuvalerie/nitchrevived/raw/binary/bin/nitchrevived";

i thought using binary would be better, so faster install. i can do bulding from source tho
