From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telepresence: remove
Date: Fri, 29 Aug 2025 19:49:06 +0000
Message-ID: <435787.rc2311026345@nixpkgs.nixlore.dev>
In-Reply-To: <435787.patch.039af6c57e09@nixpkgs.nixlore.dev>
References: <435787@nixpkgs.nixlore.dev> <435787.patch.039af6c57e09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435787#discussion_r2311026345
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/telepresence/default.nix b/pkgs/tools/networking/telepresence/default.nix
> @@ -1,64 +0,0 @@
> [...]
> -    owner = "telepresenceio";
> -    repo = "telepresence";
> -    rev = version;
> -    sha256 = "1ccc8bzcdxp6rh6llk7grcnmyc05fq7dz5w0mifdzjv3a473hsky";
> -  };
> -
> -  patches = [
> -    ./fix-versioneer.patch

There is a patch in the same folder, which needs to be removed as well.
