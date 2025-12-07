From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bugwarrior: 1.8.0 -> 2.0.0
Date: Sun, 07 Dec 2025 07:13:46 +0000
Message-ID: <465130.c3621766199@nixpkgs.nixlore.dev>
In-Reply-To: <465130@nixpkgs.nixlore.dev>
References: <465130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465130#issuecomment-3621766199
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pythonImportsCheck

It really doesn't make any sense for a user to import bugwarrior so I figured I'd switch to buildPythonApplication but nix yelled at me because I presume the python package set is only supposed to be for libraries. So I moved it to by-name. I'm assuming that is the thing to do these days but I really don't follow nixpkgs development very closely.

I'm pretty sure there's some way one is supposed to warn users of a rename (python3Packages.bugwarrior -> bugwarrior) that I should probably put in python-pkgs.nix -- can I get a hint at how to do that?

> Move to 26.05.

Given that bugwarrior is broken in 25.11 (see linked issues), I think this should be backported even though it's a major version. But if it's going to be backported, should it still be in 26.05 release notes?
