From: "asumbek" <asumbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `-l:` linker option cannot find an absolute path to a library
Date: Sun, 09 Aug 2026 13:41:55 +0000
Message-ID: <549882.c5231822027@nixpkgs.nixlore.dev>
In-Reply-To: <549882@nixpkgs.nixlore.dev>
References: <549882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549882#issuecomment-5231822027
X-GitHub-Login: asumbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here you go: https://git.gay/kromfin/repro-ld-l-flag

The above should give a minimal repro on this issue, the `repro` package should fail to build because of `-l:` flag not recognizing `lib.a` in the current directory.
