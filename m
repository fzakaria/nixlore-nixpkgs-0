From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-confetti: init at 0.1.0
Date: Thu, 10 Dec 2026 07:11:27 +0000
Message-ID: <584556.c7578291631@nixpkgs.nixlore.dev>
In-Reply-To: <584556@nixpkgs.nixlore.dev>
References: <584556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584556#issuecomment-7578291631
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto 
> as you are the author of the software and it looks brand new

1. I’m not the author of the software, the Confetti itself (only of the Tree-sitter grammar implementation), @hgs3 is.
2. Initial implementation dates Mar 31, 2025 (https://github.com/hgs3/confetti/commit/34088cde16eb960153f5e7b5888b140615140252), I’m not sure it can be considered “brand new".

> What software uses this ?

I use it for alternative syntax implementation for my programming language: https://github.com/unclechu/lispico-confetti

> i suggest you package it in a flake

The Confetti package is not very meaningful standalone, it is meant to be integrated into other projects, just as sources, as a parser and AST model provider. At least it’s the way I was using it. It’s neither a shared library nor a standalone executable.
