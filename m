From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.withPackages: python wrapper doesn't load generated env on x86_64-linux (emulated on darwin with rosetta)
Date: Sat, 15 Nov 2025 12:04:18 +0000
Message-ID: <461884.c3536422640@nixpkgs.nixlore.dev>
In-Reply-To: <461884@nixpkgs.nixlore.dev>
References: <461884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461884#issuecomment-3536422640
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant thanks!

Looking at the source, this looks correct too: 

https://github.com/NixOS/nixpkgs/blob/042d0c7f6962aedda419e86a602cb5bad42ec84a/pkgs/build-support/rust/fetch-cargo-vendor.nix#L24-L34

seems to correctly pull in requests.
