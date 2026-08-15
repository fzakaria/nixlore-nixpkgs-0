From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.httpx-socks: 0.11.0 -> 0.13.1
Date: Sat, 15 Aug 2026 15:59:05 +0000
Message-ID: <552880.rc3789709850@nixpkgs.nixlore.dev>
In-Reply-To: <552880.patch.9c7093081eb2@nixpkgs.nixlore.dev>
References: <552880@nixpkgs.nixlore.dev> <552880.patch.9c7093081eb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552880#discussion_r3789709850
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiobtclientrpc/default.nix b/pkgs/development/python-modules/aiobtclientrpc/default.nix
> @@ -68,6 +63,9 @@ buildPythonPackage (finalAttrs: {
>      "test_waiting_for_event[rtorrent_http]"
>      # Tests are outdated
>      "test_DelugeRPCRequest_equality"
> +    # Tests require htpasswd

Nit: there's a block for `htpasswd` failures already.
