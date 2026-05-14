From: "DaGenix" <DaGenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nethack: 3.6.7 -> 5.0.0
Date: Thu, 14 May 2026 14:17:40 +0000
Message-ID: <516017.c4451489393@nixpkgs.nixlore.dev>
In-Reply-To: <516017@nixpkgs.nixlore.dev>
References: <516017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516017#issuecomment-4451489393
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I completed some basic testing on my branch above: I cross compiled the curses build from x86_64 to riscv64 and tested that the resulting binary would run on riscv64 hardware. I also compiled and ran the curses and QT builds on aarch64-darwin.
