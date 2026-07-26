From: "LuckShiba" <LuckShiba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: niri
Date: Sun, 26 Jul 2026 16:36:38 +0000
Message-ID: <545976.c5084390991@nixpkgs.nixlore.dev>
In-Reply-To: <545976@nixpkgs.nixlore.dev>
References: <545976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545976#issuecomment-5084390991
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe try to find the equivalent file of [this](https://github.com/Smithay/libdisplay-info-rs/blob/main/libdisplay-info-sys/Cargo.toml#L34) in the vendored deps output and patch it. Change it to `<= 0.4.0` should do the trick.

If the library states it doesn't support 0.4.0, although it might work if forcing, I think it's not a really good idea to do that instead of having the old version packaged.
