From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluidsynth: 2.4.8 -> 2.5.0
Date: Fri, 24 Oct 2025 21:06:35 +0000
Message-ID: <453536.c3444912938@nixpkgs.nixlore.dev>
In-Reply-To: <453536@nixpkgs.nixlore.dev>
References: <453536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453536#issuecomment-3444912938
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tarball hash does not match (anymore?):

```
$ nix build --no-link github:NixOS/nixpkgs/pull/453536/merge#fluidsynth --keep-going
error: hash mismatch in fixed-output derivation '/nix/store/qs536qrmxkvvq5hcr84wxgjx0gkl3hdq-source.drv':
         specified: sha256-BzaGWZY5wODbio/qzgaqqHOVTXxPCJHSlgF9/g6w+zc=
            got:    sha256-ouPCbXg9vgxSAHsReC7dmF1cstQZ1HaUoWcLChE35Hk=
error: build of resolved derivation '/nix/store/qs536qrmxkvvq5hcr84wxgjx0gkl3hdq-source.drv' failed
```
