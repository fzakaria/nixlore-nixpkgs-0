From: "7karni" <7karni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunvox: 2.1.3 -> 2.1.4, additional desktop entries
Date: Mon, 08 Dec 2025 19:35:02 +0000
Message-ID: <467641.rc2599878095@nixpkgs.nixlore.dev>
In-Reply-To: <467641.rc2599008476@nixpkgs.nixlore.dev>
References: <467641@nixpkgs.nixlore.dev> <467641.rc2599008476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467641#discussion_r2599878095
X-GitHub-Login: 7karni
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

I read about the backup URLs earlier but forgot to change them for my own PR. Sorry about that. Fixed.
