From: "player131007" <player131007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calc: fix usage file generation
Date: Mon, 08 Jun 2026 01:43:30 +0000
Message-ID: <523584.c4644814128@nixpkgs.nixlore.dev>
In-Reply-To: <523584@nixpkgs.nixlore.dev>
References: <523584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523584#issuecomment-4644814128
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If patching the makefile was required to accomplish that, maybe that part should be raised upstream?

It's already fixed upstream. Now it uses `man` to generate the usage file.
~~Maybe I should update calc instead?~~

**EDIT**: calc has failed to auto-update for a while now
https://nixpkgs-update-logs.nix-community.org/calc/
