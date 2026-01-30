From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell, nushellPlugins: 0.109.1 -> 0.110.0, move from `pkgs/shells` to `pkgs/by-name`
Date: Fri, 30 Jan 2026 15:01:11 +0000
Message-ID: <482961.rc2746698559@nixpkgs.nixlore.dev>
In-Reply-To: <482961.rc2746470018@nixpkgs.nixlore.dev>
References: <482961@nixpkgs.nixlore.dev> <482961.rc2746470018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482961#discussion_r2746698559
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

Idk, I just know that `callPackage` either expects a `default.nix` when only presented a path, or explicitly point to the `.nix` file.
