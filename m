From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vimPlugins.fzf-lua
Date: Thu, 28 Aug 2025 10:55:52 +0000
Message-ID: <437688.c3233004176@nixpkgs.nixlore.dev>
In-Reply-To: <437688@nixpkgs.nixlore.dev>
References: <437688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437688#issuecomment-3233004176
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've seen this consistently on `aarch64` and not on `x86_64`.

Can you override the package to disable checks and see if the plugin actually works on `aarch64-linux`? If not, perhaps we should open an issue upstream and mark it as broken.

The upstream CI won't run on ubuntu-arm because it's missing fzf and it looks like apt doesn't install it.
