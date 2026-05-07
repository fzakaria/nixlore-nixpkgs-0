From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crosvm: enable gfxstream cargo feature
Date: Thu, 07 May 2026 07:49:04 +0000
Message-ID: <517528.c4395191443@nixpkgs.nixlore.dev>
In-Reply-To: <517528@nixpkgs.nixlore.dev>
References: <517528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517528#issuecomment-4395191443
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * `nix build .#crosvm` succeeds; cargo tests pass
> 
>     * `ldd $out/bin/crosvm` shows `libgfxstream_backend.so.0` linked alongside `libvirglrenderer.so.1`

Have you tested it actually works?
