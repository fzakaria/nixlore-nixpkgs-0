From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim-unwrapped: fails to launch on aarch64-linux
Date: Tue, 21 Apr 2026 20:18:26 +0000
Message-ID: <511755.c4291509961@nixpkgs.nixlore.dev>
In-Reply-To: <511755@nixpkgs.nixlore.dev>
References: <511755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511755#issuecomment-4291509961
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @teto, proot does not support strace. sudo is also not (yet) supported in nix-on-droid. I guess I'll go the bisect route.
