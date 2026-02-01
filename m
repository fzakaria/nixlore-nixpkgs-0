From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make-options-doc: builtins.toFile creates options.json without proper store path context
Date: Sun, 01 Feb 2026 20:58:53 +0000
Message-ID: <485682.c3832023662@nixpkgs.nixlore.dev>
In-Reply-To: <485682@nixpkgs.nixlore.dev>
References: <485682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485682#issuecomment-3832023662
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, separate question

https://github.com/NixOS/nixpkgs/blob/799ceb0d87a54388051a4e41ef33a9ba555c30b6/nixos/lib/make-options-doc/default.nix#L94-L102

These are not used anywhere. Why are they there?

They do get set here

https://github.com/NixOS/nixpkgs/blob/32defc76d49391d010287afc8b657d719de19013/nixos/doc/manual/default.nix#L92-L94

But they do literally nothing.
