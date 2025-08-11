From: "christo-auer" <christo-auer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: libstdc++.so.6: cannot open shared object file when using bash tool
Date: Mon, 11 Aug 2025 08:55:38 +0000
Message-ID: <432051.c3173821192@nixpkgs.nixlore.dev>
In-Reply-To: <432051@nixpkgs.nixlore.dev>
References: <432051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432051#issuecomment-3173821192
X-GitHub-Login: christo-auer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blurgyy Thanks, this works! @delafthi if this is the nix-idiomatic way to do this (creating a wrapper with `LD_LIBRARY_PATH`) I am happy to create a PR.
