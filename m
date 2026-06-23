From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter: support building grammars to WebAssembly
Date: Tue, 23 Jun 2026 20:26:44 +0000
Message-ID: <534687.c4783168549@nixpkgs.nixlore.dev>
In-Reply-To: <534687@nixpkgs.nixlore.dev>
References: <534687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534687#issuecomment-4783168549
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test:
`nom build -f. pkgsCross.wasi32.tree-sitter-grammars`

Outcome:
Hot laptop :)

162 build successes, 2 build failures. The suspects:
* `tree-sitter-grammars.tree-sitter-gitcommit`
* `tree-sitter-grammars.tree-sitter-norg`

Both failed with the error:
`> ERROR: runPhase: tree-sitter wasm grammars only support C external scanners`
