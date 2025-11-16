From: "ritishDas" <ritishDas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] added-astm
Date: Sun, 16 Nov 2025 07:03:54 +0000
Message-ID: <462139.rc2531534046@nixpkgs.nixlore.dev>
In-Reply-To: <462139.rc2531381961@nixpkgs.nixlore.dev>
References: <462139@nixpkgs.nixlore.dev> <462139.rc2531381961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462139#discussion_r2531534046
X-GitHub-Login: ritishDas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astm/package.nix b/pkgs/by-name/as/astm/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  pname = "astm";
> +  version = "1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "ritishDas";
> +    rev = "master";

ok noted thank you
