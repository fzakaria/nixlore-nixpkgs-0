From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix broken-string-escape
Date: Mon, 22 Dec 2025 09:22:33 +0000
Message-ID: <473065.rc2639215509@nixpkgs.nixlore.dev>
In-Reply-To: <473065.rc2639167001@nixpkgs.nixlore.dev>
References: <473065@nixpkgs.nixlore.dev> <473065.rc2639167001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473065#discussion_r2639215509
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmath/package.nix b/pkgs/by-name/lm/lmath/package.nix
> @@ -39,7 +39,7 @@ appimageTools.wrapType2 {
>    passthru.updateScript = nix-update-script {
>      extraArgs = [
>        "--version-regex"
> -      "^r([0-9\.]*)"
> +      "^r([0-9\\.]*)"

Shouldn't be needed :+1:
