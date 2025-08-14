From: "ljxfstorm" <ljxfstorm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gemini-cli-bin: init at 0.3.4
Date: Thu, 14 Aug 2025 07:44:27 +0000
Message-ID: <432759.rc2275765506@nixpkgs.nixlore.dev>
In-Reply-To: <432759.rc2275623854@nixpkgs.nixlore.dev>
References: <432759@nixpkgs.nixlore.dev> <432759.rc2275623854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432759#discussion_r2275765506
X-GitHub-Login: ljxfstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli-bin/package.nix b/pkgs/by-name/ge/gemini-cli-bin/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  version = "0.1.21";
> +
> +  owner = "google-gemini";
> +  repo = "gemini-cli";
> +  asset = "gemini.js";
> +
> +  src = fetchurl {
> +    url = "https://github.com/${owner}/${repo}/releases/download/v${version}/${asset}";

Done. Refactored `rec` with `finalAttrs`.
