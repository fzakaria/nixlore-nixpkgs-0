From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.buildLuarocksPackages: build package BEFORE testing package
Date: Sun, 10 May 2026 16:03:10 +0000
Message-ID: <448444.rc3215119291@nixpkgs.nixlore.dev>
In-Reply-To: <448444.rc3214983113@nixpkgs.nixlore.dev>
References: <448444@nixpkgs.nixlore.dev> <448444.rc3214983113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448444#discussion_r3215119291
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix

we are not using lux yet. Let's not duplicate code for the sake of an hypothetical lux support.
