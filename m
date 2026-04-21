From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim-unwrapped: fails to launch on aarch64-linux
Date: Tue, 21 Apr 2026 13:51:27 +0000
Message-ID: <511755.c4289066655@nixpkgs.nixlore.dev>
In-Reply-To: <511755@nixpkgs.nixlore.dev>
References: <511755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511755#issuecomment-4289066655
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to remove potential wrapper interference, I would test with "neovim-unwrapped". 
Try looking at the log of `strace -olog -f nvim`.
Could be something with libuv.
