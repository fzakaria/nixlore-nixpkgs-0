From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wg-access-server: 0.13.0 -> 1.0.0
Date: Sun, 15 Nov 2026 11:41:31 +0000
Message-ID: <551823.rc4578210421@nixpkgs.nixlore.dev>
In-Reply-To: <551823.patch.06def05f92c2@nixpkgs.nixlore.dev>
References: <551823@nixpkgs.nixlore.dev> <551823.patch.06def05f92c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551823#discussion_r4578210421
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wg/wg-access-server/package.nix b/pkgs/by-name/wg/wg-access-server/package.nix
> @@ -6,22 +6,22 @@
> [...]
> -  nodejs_22,
> +  nix-update-script,
>  }:
>  
>  buildGoModule (finalAttrs: {
>    pname = "wg-access-server";
> -  version = "0.13.1";
> +  version = "1.0.0";

Current version is 1.3.0
