From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs-lib/formats: reimplement toml.generate with Rust
Date: Wed, 03 Jun 2026 15:03:02 +0000
Message-ID: <513796.c4613771656@nixpkgs.nixlore.dev>
In-Reply-To: <513796@nixpkgs.nixlore.dev>
References: <513796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513796#issuecomment-4613771656
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> builtins.fromJSON ''"\u001d"''

That worked good enough for me, but I commented one of the keybindings because it used to attach to `"\u0000"` which sadly triggers:

> `error: input string '␀' cannot be represented as Nix string because it contains null byte`

But I don't think I ever used that binding anyway.
