From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guitarix: move to by-name and refactor
Date: Tue, 16 Dec 2025 04:33:19 +0000
Message-ID: <470920.rc2621728781@nixpkgs.nixlore.dev>
In-Reply-To: <470920.rc2617906515@nixpkgs.nixlore.dev>
References: <470920@nixpkgs.nixlore.dev> <470920.rc2617906515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470920#discussion_r2621728781
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guitarix/package.nix b/pkgs/by-name/gu/guitarix/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "guitarix";
> +  version = "0.47.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "brummer10";
> +    repo = "guitarix";
> +    rev = "V0.47.0";

Done.
