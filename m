From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: niri
Date: Sun, 26 Jul 2026 14:57:51 +0000
Message-ID: <545976.c5084021985@nixpkgs.nixlore.dev>
In-Reply-To: <545976@nixpkgs.nixlore.dev>
References: <545976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545976#issuecomment-5084021985
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe try to find the equivalent file of [this](https://github.com/Smithay/libdisplay-info-rs/blob/main/libdisplay-info-sys/Cargo.toml#L34) in the vendored deps output and patch it. Change it to `<= 0.4.0` should do the trick.
