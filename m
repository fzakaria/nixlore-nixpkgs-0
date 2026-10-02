From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headroom-ai, ast-grep-cli: init
Date: Fri, 02 Oct 2026 21:28:05 +0000
Message-ID: <529964.c5961754738@nixpkgs.nixlore.dev>
In-Reply-To: <529964@nixpkgs.nixlore.dev>
References: <529964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529964#issuecomment-5961754738
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a work-in-progress overlay that I plan to upstream eventually, but getting all the tests to pass in the sandbox is very annoying.

Headroom is also a bit sneaky as it falls back to downloading binaries that it doesn't find on `$PATH` so those need to be carefully wrapped in its env. This includes at least ast-grep, difftastic and scc.

In case you need a fresh starting point: https://github.com/attilaolah/os/blob/19fae2eb8ccf1eb5a3afae98cc2c94dac93bc7c6/overlays/headroom_ai.nix

Many of the changes in this original PR are no longer necessary.
