From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.buildLuarocksPackages: build package BEFORE testing package
Date: Wed, 25 Feb 2026 22:45:14 +0000
Message-ID: <448444.c3962586813@nixpkgs.nixlore.dev>
In-Reply-To: <448444@nixpkgs.nixlore.dev>
References: <448444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448444#issuecomment-3962586813
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AAAAHHHHH NO GIT PLZ THIS WAS A MISTAKE I HAD ALREADY MERGED BEFORE DOING THAT

Edit: Wow that one was a mess to clean up

The commit names are different, but they contain the same content as they did before, the first one just moves it to buildPhase, the second one builds it in buildPhase but then still waits until installPhase to install it.

We need to decide if we want to wait until intallPhase to copy it, or not.
