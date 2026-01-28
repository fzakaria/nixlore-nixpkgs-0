From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.xorg: deprecate package set
Date: Wed, 28 Jan 2026 09:48:07 +0000
Message-ID: <479724.rc2735781197@nixpkgs.nixlore.dev>
In-Reply-To: <479724.patch.99f20e75ab07@nixpkgs.nixlore.dev>
References: <479724@nixpkgs.nixlore.dev> <479724.patch.99f20e75ab07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479724#discussion_r2735781197
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1927,6 +1927,263 @@ mapAliases {
>    xmlroff = throw "'xmlroff' has been removed as it is unmaintained and broken"; # Added 2025-05-18
>    xo = throw "Use 'dbtpl' instead of 'xo'"; # Added 2025-09-28
>    xonsh-unwrapped = throw "'xonsh-unwrapped' has been renamed to/replaced by 'python3Packages.xonsh'"; # Converted to throw 2025-10-27
> +  xorg =

We'll need to add a comment saying when this alias was added somewhere.
