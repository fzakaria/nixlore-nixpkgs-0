From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-jsonrpc-server: drop
Date: Thu, 13 Nov 2025 13:42:59 +0000
Message-ID: <460711.rc2523523450@nixpkgs.nixlore.dev>
In-Reply-To: <460711.rc2522074113@nixpkgs.nixlore.dev>
References: <460711@nixpkgs.nixlore.dev> <460711.rc2522074113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460711#discussion_r2523523450
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -366,6 +365,7 @@ mapAliases {
>    python-bring-api = throw "python-bring-api was removed because Home Assistant switched to bring-api"; # added 2025-10-03
>    python-ethtool = throw "'python-ethtool' has been renamed to/replaced by 'ethtool'"; # Converted to throw 2025-10-29
>    python-igraph = throw "'python-igraph' has been renamed to/replaced by 'igraph'"; # Converted to throw 2025-10-29
> +  python-jsonrpc-server = throw "python-jsonrpc-server was removed because we don't package software from fascists"; # added 2025-11-11

Applied.  Also to the commit text.  And fixed the missing "has been removed".
