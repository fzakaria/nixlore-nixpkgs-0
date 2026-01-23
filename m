From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labelife-label-printer: 2.0.0 -> 2.2.0.002
Date: Fri, 23 Jan 2026 16:01:14 +0000
Message-ID: <463752.rc2721828709@nixpkgs.nixlore.dev>
In-Reply-To: <463752.rc2721696535@nixpkgs.nixlore.dev>
References: <463752@nixpkgs.nixlore.dev> <463752.rc2721696535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463752#discussion_r2721828709
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labelife-label-printer/package.nix b/pkgs/by-name/la/labelife-label-printer/package.nix
> @@ -73,6 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
>      maintainers = with lib.maintainers; [ daniel-fahey ];
>      platforms = [
>        "aarch64-linux"
> +      "armv6l-linux"
>        "armv7l-linux"
>        "i686-linux"
>        "x86_64-linux"

I had to move the system-to-architecture mapping into a local `let` binding (`archAttrset`), but it's DRY now.
