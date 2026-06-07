From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 1.4.4 -> 1.5.4
Date: Sun, 07 Jun 2026 07:04:43 +0000
Message-ID: <527683.c4641731149@nixpkgs.nixlore.dev>
In-Reply-To: <527683@nixpkgs.nixlore.dev>
References: <527683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527683#issuecomment-4641731149
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested it a little and it seems like the fix is doing `RUSTFLAGS = "-C code-model=large";` instead of `NIX_CFLAGS_LINK = "-ld64";`.

Thanks for researching the fix :)
