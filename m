From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] execline: add passthru.quoteArgs
Date: Thu, 07 Aug 2025 20:48:23 +0000
Message-ID: <430131.c3165663505@nixpkgs.nixlore.dev>
In-Reply-To: <430131@nixpkgs.nixlore.dev>
References: <430131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430131#issuecomment-3165663505
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't remember exactly how to deal with `arg`s that start with a space? I guess that doesn't need special treatment because the block terminator clarifies how much to strip?

The termination of blocks is done with "empty words", the leading spaces are there to make nested empty words into non-empty words. I don't think we have to worry about leading spaces getting chomped or terminating a block early.
https://skarnet.org/software/execline/el_semicolon.html
