From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ascii-chess: init at 1.2
Date: Wed, 06 May 2026 10:10:38 +0000
Message-ID: <477932.rc3194620618@nixpkgs.nixlore.dev>
In-Reply-To: <477932.rc3190712710@nixpkgs.nixlore.dev>
References: <477932@nixpkgs.nixlore.dev> <477932.rc3190712710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477932#discussion_r3194620618
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/ascii-chess/package.nix b/pkgs/by-name/as/ascii-chess/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "ascii-chess";
> +  version = "1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "Parigyan";
> +    repo = "ASCII-Chess";
> +    rev = "f8cb9f102caa9188bbac511fe7c6df4f5759e821";

see https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+is%3Aopen+author%3AZaczero
