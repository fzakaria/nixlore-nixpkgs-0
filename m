From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron{,-bin,-chromedriver}: 38 -> 41
Date: Sat, 21 Mar 2026 09:46:13 +0000
Message-ID: <501642.rc2969390805@nixpkgs.nixlore.dev>
In-Reply-To: <501642.rc2967431503@nixpkgs.nixlore.dev>
References: <501642@nixpkgs.nixlore.dev> <501642.rc2967431503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501642#discussion_r2969390805
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/splayer/package.nix b/pkgs/by-name/sp/splayer/package.nix
> @@ -19,6 +19,9 @@
>    nix-update-script,
>    removeReferencesTo,
>  }:
> +let
> +  electron = electron_40;
> +in

Sure, we can pin it to an older version, but if it works with a newer one, shouldn't we prefer that?
