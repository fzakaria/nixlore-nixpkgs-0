From: "7karni" <7karni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: turbo-unwrapped
Date: Thu, 27 Nov 2025 20:40:21 +0000
Message-ID: <464302.c3587225211@nixpkgs.nixlore.dev>
In-Reply-To: <464302@nixpkgs.nixlore.dev>
References: <464302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464302#issuecomment-3587225211
X-GitHub-Login: 7karni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

glad it works!

the `-I` flag simply overrides the `$NIX_PATH`. the tarball it points to could still be cached with a ttl

more here: https://nix.dev/manual/nix/2.28/command-ref/conf-file.html#conf-tarball-ttl
