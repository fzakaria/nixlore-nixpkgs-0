From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-talk-desktop: add darwin support
Date: Thu, 23 Oct 2025 08:05:05 +0000
Message-ID: <442932.rc2454274408@nixpkgs.nixlore.dev>
In-Reply-To: <442932.patch.b031816f58e7@nixpkgs.nixlore.dev>
References: <442932@nixpkgs.nixlore.dev> <442932.patch.b031816f58e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442932#discussion_r2454274408
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
> @@ -21,97 +21,139 @@
> [...]
> -
> -  icon = fetchurl {
> -    url = "https://raw.githubusercontent.com/nextcloud/talk-desktop/refs/tags/v1.0.0/img/icons/icon.png";
> -    hash = "sha256-DteSSuxIs0ukIJrvUO/3Mrh5F2GG5UAVvGRZUuZonkg=";
> +  # Only x86_64-linux is supported with Darwin support being universal
> +  sources = {
> +    # Building from source would require building also building Server and Talk components
> +    # See https://github.com/nextcloud/talk-desktop?tab=readme-ov-file#%EF%B8%8F-prerequisites

FYI: https://github.com/NixOS/nixpkgs/pull/442910
