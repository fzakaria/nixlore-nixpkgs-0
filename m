From: "spinda" <spinda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.withPackages: python wrapper doesn't load generated env on x86_64-linux (emulated on darwin with rosetta)
Date: Mon, 17 Nov 2025 18:07:45 +0000
Message-ID: <461884.c3543238002@nixpkgs.nixlore.dev>
In-Reply-To: <461884@nixpkgs.nixlore.dev>
References: <461884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461884#issuecomment-3543238002
X-GitHub-Login: spinda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this bug today trying to build a package for `aarch64-linux` under `x86_64-linux` using QEMU/binfmt_misc emulation, so it's not Darwin-specific.
