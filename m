From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.inject: 5.3.0 -> 5.3.0-unstable-2026-01-05
Date: Sun, 29 Mar 2026 16:58:32 +0000
Message-ID: <504717.rc3006467036@nixpkgs.nixlore.dev>
In-Reply-To: <504717.patch.e95f5c6fa73b@nixpkgs.nixlore.dev>
References: <504717@nixpkgs.nixlore.dev> <504717.patch.e95f5c6fa73b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504717#discussion_r3006467036
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inject/default.nix b/pkgs/development/python-modules/inject/default.nix

I am not entirely convinced that bumping this to an unstable version is worth fixing two 3.14 failures. There are no breaking changes, but still, the upstream will make a release sooner or later.
