From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.options.optionAttrSetToDocList: add `visible = "transparent"`
Date: Thu, 11 Sep 2025 15:58:16 +0000
Message-ID: <441782.c3281591391@nixpkgs.nixlore.dev>
In-Reply-To: <441782@nixpkgs.nixlore.dev>
References: <441782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441782#issuecomment-3281591391
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did notice duplicate and out of date docs in the NixOS manual, but that's also out of scope for this PR.

I did a quick grep for `"shallow"` and didn't find anything, hence why I only touched the nixdoc comments.

Looking closer, there's [`#sec-option-declarations`](https://nixos.org/manual/nixos/unstable/#sec-option-declarations). It seems like `visible` and `internal` are currently undocumented in the manual 👀 

Personally, I'd like to remove the duplication and generate docs for functions like this using [nixdoc](https://github.com/nix-community/nixdoc), like we do for (e.g.) most of `lib`.
