From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonwave: init at 1.4.2
Date: Fri, 04 Dec 2026 18:19:51 +0000
Message-ID: <588659.rc4803990258@nixpkgs.nixlore.dev>
In-Reply-To: <588659.rc4793214140@nixpkgs.nixlore.dev>
References: <588659@nixpkgs.nixlore.dev> <588659.rc4793214140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588659#discussion_r4803990258
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonwave/package.nix b/pkgs/by-name/mo/moonwave/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  sourceRoot = "${finalAttrs.src.name}/cli";
> +
> +  npmDepsHash = "sha256-i8AWDjrSMIMaHRM7nDiQwf703M1i0BZepRE3Occ5i8g=";
> +  npmBuildScript = "tsc";
> +
> +  nativeBuildInputs = [
> +    makeWrapper

thank you for addressing this, feel free to resolve this (I can't for some reason)
