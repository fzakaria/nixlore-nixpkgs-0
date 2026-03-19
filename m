From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: disable afalgeng on RISC-V
Date: Thu, 19 Mar 2026 00:03:31 +0000
Message-ID: <501061.c4086457958@nixpkgs.nixlore.dev>
In-Reply-To: <501061@nixpkgs.nixlore.dev>
References: <501061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501061#issuecomment-4086457958
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The existing `isAarch64` condition has the same root cause

No it doesn't? Hydra has (native) aarch64-linux machines and does not use qemu-user emulation
