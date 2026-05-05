From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ascii-chess: init at 1.2
Date: Tue, 05 May 2026 20:10:04 +0000
Message-ID: <477932.rc3191269542@nixpkgs.nixlore.dev>
In-Reply-To: <477932.rc3190712710@nixpkgs.nixlore.dev>
References: <477932@nixpkgs.nixlore.dev> <477932.rc3190712710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477932#discussion_r3191269542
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

ye but committers dont want to merge anything without a review and i have 10s of dead PRs because of that and im just waiting for a miracle at this point
