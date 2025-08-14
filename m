From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arashi: init at unstable-2025-08-14
Date: Thu, 14 Aug 2025 19:00:59 +0000
Message-ID: <433675.rc2277490476@nixpkgs.nixlore.dev>
In-Reply-To: <433675.patch.ce3fd0217d10@nixpkgs.nixlore.dev>
References: <433675@nixpkgs.nixlore.dev> <433675.patch.ce3fd0217d10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433675#discussion_r2277490476
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/arashi-icon-theme/default.nix b/pkgs/data/icons/arashi-icon-theme/default.nix

New packages must be added in `pkgs/by-name`. Note that this currently has "0 rebuilds", which means that the package is not even picked up, yet. By putting it in `by-name`, it will be picked up automatically.
