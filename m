From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frodo4: init at 4.5
Date: Thu, 15 Jan 2026 23:16:22 +0000
Message-ID: <480501.rc2696300196@nixpkgs.nixlore.dev>
In-Reply-To: <480501.patch.b245e75e06e7@nixpkgs.nixlore.dev>
References: <480501@nixpkgs.nixlore.dev> <480501.patch.b245e75e06e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480501#discussion_r2696300196
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frodo4/package.nix b/pkgs/by-name/fr/frodo4/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "frodo4";
> +  version = "4.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "cebix";
> +    repo = "frodo4";
> +    tag = "v${version}";

Use `finalAttrs.version` pattern
