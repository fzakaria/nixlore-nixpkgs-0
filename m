From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: shrink bootstrap closure
Date: Wed, 29 Apr 2026 05:51:28 +0000
Message-ID: <513872.c4341211625@nixpkgs.nixlore.dev>
In-Reply-To: <513872@nixpkgs.nixlore.dev>
References: <513872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513872#issuecomment-4341211625
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi I cannot reproduce:

```
$ nix build -L .#legacyPackages.x86_64-linux.pkgsi686Linux.minimal-bootstrap.coreutils-musl 
$ readlink -f result
/nix/store/24jjs5dq88rlpw9wx4h5dzlx8wsqp72f-bootstrap-coreutils-musl-9.10

```
