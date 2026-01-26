From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: universal-android-debloater: Crash in wgpu-core
Date: Mon, 26 Jan 2026 22:54:11 +0000
Message-ID: <484118.c3802147011@nixpkgs.nixlore.dev>
In-Reply-To: <484118@nixpkgs.nixlore.dev>
References: <484118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484118#issuecomment-3802147011
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe that an additional issue is that vendored dependencies aren't getting updated. (I assume Rust packaging vendors dependencies?)

The term "vendor" has no meaning in this context. Could you try to run `nix run -f. universal-android-debloater` when inside `nixpkgs` in the latest branch `master`? I'm sorry but `nix-shell -p` is too antique :) (I'd strongly recommend to you to transition to `nix profile` and a `nix shell`).
