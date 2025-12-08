From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunvox: 2.1.3 -> 2.1.4, additional desktop entries
Date: Mon, 08 Dec 2025 15:13:36 +0000
Message-ID: <467641.rc2599008476@nixpkgs.nixlore.dev>
In-Reply-To: <467641.patch.2cf19918ced0@nixpkgs.nixlore.dev>
References: <467641@nixpkgs.nixlore.dev> <467641.patch.2cf19918ced0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467641#discussion_r2599008476
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sunvox/package.nix b/pkgs/by-name/su/sunvox/package.nix
> @@ -35,15 +35,15 @@ let
> [...]
> -  version = "2.1.3";
> +  version = "2.1.4";
>  
>    src = fetchzip {
>      urls = [
>        "https://www.warmplace.ru/soft/sunvox/sunvox-${finalAttrs.version}.zip"
>        # Upstream removes downloads of older versions, please save bumped versions to archive.org
>        "https://web.archive.org/web/20251019141206/https://www.warmplace.ru/soft/sunvox/sunvox-${finalAttrs.version}.zip"

Please save the new version on the [wayback machine](https://web.archive.org/), and update the timestamp in this URL. This upstream doesn't keep older versions around for too long, so we need a fallback URL.
