From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexagonrpc: init at 0.4.0
Date: Mon, 24 Nov 2025 18:54:09 +0000
Message-ID: <462552.rc2557362096@nixpkgs.nixlore.dev>
In-Reply-To: <462552.patch.6b0fdbceb601@nixpkgs.nixlore.dev>
References: <462552@nixpkgs.nixlore.dev> <462552.patch.6b0fdbceb601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462552#discussion_r2557362096
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hexagonrpc/package.nix b/pkgs/by-name/he/hexagonrpc/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "hexagonrpc";
> +  version = "0.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "linux-msm";
> +    repo = "hexagonrpc";
> +    rev = "v${finalAttrs.version}";

This should be tag
