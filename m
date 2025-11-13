From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-jsonrpc-server: drop
Date: Thu, 13 Nov 2025 18:49:58 +0000
Message-ID: <460711.rc2524569842@nixpkgs.nixlore.dev>
In-Reply-To: <460711.rc2524558341@nixpkgs.nixlore.dev>
References: <460711@nixpkgs.nixlore.dev> <460711.rc2524558341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460711#discussion_r2524569842
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -365,6 +365,7 @@ mapAliases {
>    python-bring-api = throw "python-bring-api was removed because Home Assistant switched to bring-api"; # added 2025-10-03
>    python-ethtool = throw "'python-ethtool' has been renamed to/replaced by 'ethtool'"; # Converted to throw 2025-10-29
>    python-igraph = throw "'python-igraph' has been renamed to/replaced by 'igraph'"; # Converted to throw 2025-10-29
> +  python-jsonrpc-server = throw "python-jsonrpc-server has been removed because it was no longer used by anything"; # added 2025-11-11

You are welcome to add it back. The only valid grounds for removal are it being unused, and if it is in fact an in-use leaf package, and there is evidence for this usage, there is no grounds for it it not to be re-included.
