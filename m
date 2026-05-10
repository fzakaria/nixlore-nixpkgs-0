From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.buildLuarocksPackages: build package BEFORE testing package
Date: Sun, 10 May 2026 14:19:45 +0000
Message-ID: <448444.rc3214983113@nixpkgs.nixlore.dev>
In-Reply-To: <448444.patch.9b3423523a42@nixpkgs.nixlore.dev>
References: <448444@nixpkgs.nixlore.dev> <448444.patch.9b3423523a42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448444#discussion_r3214983113
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix

doesnt it work with the generated luarocks config ? that's where we have the trees defined so far. `addPathForLuarocksTree` looks similar to the existing `addToLuaPath` (and variants) ?
