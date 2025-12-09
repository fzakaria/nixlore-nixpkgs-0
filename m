From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.selectolax: 0.4.4 -> 0.4.6
Date: Tue, 09 Dec 2025 22:37:22 +0000
Message-ID: <469412.rc2604595562@nixpkgs.nixlore.dev>
In-Reply-To: <469412.patch.5a3fccba8194@nixpkgs.nixlore.dev>
References: <469412@nixpkgs.nixlore.dev> <469412.patch.5a3fccba8194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469412#discussion_r2604595562
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/selectolax/default.nix b/pkgs/development/python-modules/selectolax/default.nix

Can we update the lexbor package to an unstable version rather than override it here?
See https://github.com/NixOS/nixpkgs/pull/421201.
