From: "quinnputer" <quinnputer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] safe-chain: init at 1.5.25
Date: Wed, 14 Oct 2026 08:57:59 +0000
Message-ID: <573150.rc4268740692@nixpkgs.nixlore.dev>
In-Reply-To: <573150.rc4266463044@nixpkgs.nixlore.dev>
References: <573150@nixpkgs.nixlore.dev> <573150.rc4266463044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573150#discussion_r4268740692
X-GitHub-Login: quinnputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/safe-chain/package.nix b/pkgs/by-name/sa/safe-chain/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  dontNpmBuild = true;
> +  npmDepsHash = "sha256-LjuQ31NYepEZBS8PNSEDmRpNMSB+gYM/DbZHDjCBw3s=";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "AikidoSec";
> +    repo = finalAttrs.pname;

Should I do this for the version/tag as well, or is it just for the name that this is an issue?
