From: "skowalak" <skowalak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paisa: 0.7.3 -> 0.7.4
Date: Wed, 04 Feb 2026 15:59:46 +0000
Message-ID: <486506.c3848296714@nixpkgs.nixlore.dev>
In-Reply-To: <486506@nixpkgs.nixlore.dev>
References: <486506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486506#issuecomment-3848296714
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

okay, after some investigation i believe the breakage on aarch64-darwin is caused by a clang upgrade.
1. no native dependencies have changed since paisa 0.7.3
2. building paisa 0.7.3 in nixpkgs fails too now on aarch64-darwin with the same error

i don't really think we can do much here, except hope that upstream will upgrade dependencies to a point where they build with an up-to-date darwin clang.
i will mark the package as broken on darwin and wait a few days if someone with a little more macos experience can maybe review this.
