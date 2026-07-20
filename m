From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: nixos/test-driver: expose as a python library
Date: Mon, 20 Jul 2026 17:00:23 +0000
Message-ID: <543820.c5024891327@nixpkgs.nixlore.dev>
In-Reply-To: <543820@nixpkgs.nixlore.dev>
References: <543820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543820#issuecomment-5024891327
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This also could have caught issues that would have been introduced through changes to the `nixos-test-driver` easier. [This](https://github.com/nix-community/disko/pull/1258/changes/8ebce63228c7fe1b622d4256dbf579ae17482054) nixpkgs bump introduced a silent! error in the test driver, which could have been caught through proper type checking.

That's good to know. If stuff fails downstream i only get to know about this via our customers when they say something. Might be worth another ticket if you have a reproducer.
