From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: Make EFI_ZBOOT and rebuildImage work on riscv64
Date: Sun, 29 Nov 2026 19:14:59 +0000
Message-ID: <594828.c7261128714@nixpkgs.nixlore.dev>
In-Reply-To: <594828@nixpkgs.nixlore.dev>
References: <594828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594828#issuecomment-7261128714
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm just confused I didn't have an understandable error in my test without that PR, hope it's not a transient error due to my builder.

Check `nix log /nix/store/asnzhgw7c1zkivyczpvlx6zvhfdd9h5s-linux-riscv64-unknown-linux-gnu-6.1.193.drv` as the logs suggest. I think due to the way the Linux build happens, the error is usually before the final few lines, because these build steps are completed after the error occurs but before the processes were all terminated
