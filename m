From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: prepare Rust packages for structuredAttrs by putting variables in env
Date: Thu, 08 Jan 2026 11:42:22 +0000
Message-ID: <472376.c3723492000@nixpkgs.nixlore.dev>
In-Reply-To: <472376@nixpkgs.nixlore.dev>
References: <472376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472376#issuecomment-3723492000
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As discussed on chat, this is a mass rebuild (about 50k jobs [on Hydra](https://hydra.nixos.org/jobset/nixpkgs/unstable)). No idea why it hasn't been detected, but except for x86_64-linux it rebuilds `cargo` via introducing empty `RUSTFLAGS`.

Not trying to nit-pick but just checking that we're on the same page: the effect is that an existing `RUSTFLAGS = null;` gets removed, right?
