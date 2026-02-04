From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-code: 2.1.25 -> 2.1.31
Date: Wed, 04 Feb 2026 07:27:37 +0000
Message-ID: <486834.c3845802148@nixpkgs.nixlore.dev>
In-Reply-To: <486834@nixpkgs.nixlore.dev>
References: <486834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486834#issuecomment-3845802148
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error seems unrelated:

>  $ nix-build --dry-run nixpkgs/untrusted/ci --arg nixpkgs ./nixpkgs/untrusted-pinned -A shell --argstr system aarch64-darwin
unpacking 'https://github.com/numtide/treefmt-nix/archive/e96d59dff5c0d7fddb9d113ba108f03c3ef99eca.tar.gz' into the Git cache...
warning: error: unable to download 'https://github.com/numtide/treefmt-nix/archive/e96d59dff5c0d7fddb9d113ba108f03c3ef99eca.tar.gz': HTTP error 502
