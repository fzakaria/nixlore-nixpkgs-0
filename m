From: "rsahwe" <rsahwe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] piskel: init at 0.15.2-SNAPSHOT-unstable-2026-04-09
Date: Mon, 13 Apr 2026 18:53:31 +0000
Message-ID: <509659.c4238853094@nixpkgs.nixlore.dev>
In-Reply-To: <509659@nixpkgs.nixlore.dev>
References: <509659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509659#issuecomment-4238853094
X-GitHub-Login: rsahwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`__structuredAttrs` causes a build failure for me, probably because [`prefetch-npm-deps` requires the `npmDeps` variable to be set](https://github.com/NixOS/nixpkgs/blob/d17aeaf88dea0fe37c73d33629d71cb51deafdb0/pkgs/build-support/node/prefetch-npm-deps/src/main.rs#L326) (which is not set with `__structuredAttrs` apparently). What should I do?
