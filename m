From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny-unwrapped: fix cross compile
Date: Wed, 04 Mar 2026 14:23:59 +0000
Message-ID: <496178.rc2884083567@nixpkgs.nixlore.dev>
In-Reply-To: <496178.patch.ed3af005ba04@nixpkgs.nixlore.dev>
References: <496178@nixpkgs.nixlore.dev> <496178.patch.ed3af005ba04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496178#discussion_r2884083567
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cinny-unwrapped/package.nix b/pkgs/by-name/ci/cinny-unwrapped/package.nix
> @@ -29,18 +29,11 @@ buildNpmPackage rec {
>  
>    npmDepsHash = "sha256-2Lrd0jAwAH6HkwLHyivqwaEhcpFAIALuno+MchSIfxo=";
>  
> -  nativeBuildInputs = [
> -    python3
> -    pkg-config
> +  # Skip rebuilding native modules during cross-compilation since they're not needed for the web app

The comment might no longer be necessary.
