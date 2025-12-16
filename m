From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: 3.2.10 -> 3.2.11
Date: Tue, 16 Dec 2025 21:50:52 +0000
Message-ID: <468782.rc2624865099@nixpkgs.nixlore.dev>
In-Reply-To: <468782.rc2624793810@nixpkgs.nixlore.dev>
References: <468782@nixpkgs.nixlore.dev> <468782.rc2624793810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468782#discussion_r2624865099
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/r2/r2modman/package.nix b/pkgs/by-name/r2/r2modman/package.nix

You're right, it's a known issue I forgot about: https://github.com/NixOS/nixpkgs/issues/32084.
Generally speaking `fetchpatch2` has more issues than `fetchpatch` (the 2nd version also includes this rename bug).
Use `fetchurl` instead.
