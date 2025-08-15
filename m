From: "gignsky" <gignsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] carapace: 1.3.3 -> 1.4.1
Date: Fri, 15 Aug 2025 07:25:57 +0000
Message-ID: <433904.rc2278451217@nixpkgs.nixlore.dev>
In-Reply-To: <433904.rc2278443452@nixpkgs.nixlore.dev>
References: <433904@nixpkgs.nixlore.dev> <433904.rc2278443452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433904#discussion_r2278451217
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
> @@ -23,7 +23,7 @@ let
>    # NOTE: when updating this to a new non-patch version, please also try to
>    # update the plugins. Plugins only work if they are compiled for the same
>    # major/minor version.
> -  version = "0.104.0";
> +  version = "0.106.1";

I don't think this is a good suggestion since I am simply following the update commit from nixpkgs/master
