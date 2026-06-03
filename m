From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs-lib/formats: reimplement toml.generate with Rust
Date: Wed, 03 Jun 2026 00:15:35 +0000
Message-ID: <513796.c4608008199@nixpkgs.nixlore.dev>
In-Reply-To: <513796@nixpkgs.nixlore.dev>
References: <513796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513796#issuecomment-4608008199
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can use `""` (github might normalize this, but it's the literal character, in vim you can input it with `<c-v> <c-]>`) or `builtins.fromJSON ''"\u001d"''` instead, the behavior is correct, the reason it's so ugly is because of nix's limited utf8 support, it just breaks the hack used by home manager
