From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: Fix cross builds with TCL, and Windows builds
Date: Sat, 15 Aug 2026 19:52:19 +0000
Message-ID: <553056.rc3790134585@nixpkgs.nixlore.dev>
In-Reply-To: <553056.patch.97ab3112c6a8@nixpkgs.nixlore.dev>
References: <553056@nixpkgs.nixlore.dev> <553056.patch.97ab3112c6a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553056#discussion_r3790134585
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
> @@ -58,6 +58,40 @@ stdenv.mkDerivation rec {
> [...]
> +    # https://sqlite.org/forum/forumpost?udc=1&name=fe9e99eb27c8c2ba
> +    #
> +    # The intent is to submit it there once I have enough forum privileges
> +    # to do so. The Nixpkgs copy will remain the sole copy in the meantime.
> +    #
> +    # TODO make it unconditional next mass rebuild. If version of this is
> +    # upstreamed, also replace this with a fetchpatch of the final landed
> +    # change for older versions.

Possible to land this into staging directly?
