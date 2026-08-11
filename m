From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/emptty: init module
Date: Tue, 11 Aug 2026 22:45:21 +0000
Message-ID: <537820.r4910183814@nixpkgs.nixlore.dev>
In-Reply-To: <537820@nixpkgs.nixlore.dev>
References: <537820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537820#pullrequestreview-4910183814
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a few initial comments, some of them taken from the `ly` module which seems really similar in many ways.

I've been trying to adapt the nixos tests from `ly`, but I'm struggling a bit with the tty text matcher not finding the `Password` string for some reason. Will follow up soon, ping me if no activity in a week :)

EDIT: it's the "ascii" art logo, it consists of multiple code units and offsets the 80-char folding in the nixos test framework... Should probably be fixed in the test framework instead of finding a workaround.
