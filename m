From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 1.4.4 -> 1.5.4
Date: Mon, 08 Jun 2026 09:30:19 +0000
Message-ID: <527683.c4647324589@nixpkgs.nixlore.dev>
In-Reply-To: <527683@nixpkgs.nixlore.dev>
References: <527683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527683#issuecomment-4647324589
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream uses lld to work around the same issue. We are currently not setting a specific linker on darwin, so we default to ld64.

https://github.com/zed-industries/zed/blob/88e5c6d2faad2a556deb3250357df6f720b7fb3c/nix/build.nix#L253-L257
