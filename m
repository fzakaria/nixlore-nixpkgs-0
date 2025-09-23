From: "priyaananthasankar" <priyaananthasankar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aks-mcp-server: init at v0.0.08
Date: Tue, 23 Sep 2025 20:32:15 +0000
Message-ID: <443662.rc2373383762@nixpkgs.nixlore.dev>
In-Reply-To: <443662.rc2371240926@nixpkgs.nixlore.dev>
References: <443662@nixpkgs.nixlore.dev> <443662.rc2371240926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443662#discussion_r2373383762
X-GitHub-Login: priyaananthasankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/aks-mcp-server/package.nix b/pkgs/by-name/ak/aks-mcp-server/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  pname = "aks-mcp-server";
> +  version = "0.0.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "Azure";
> +    repo = "aks-mcp";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-pwwMyPRpyc89BQ9c1B8dxWyI06QX0iHNiH79xvilMlQ=";

Fixed.
