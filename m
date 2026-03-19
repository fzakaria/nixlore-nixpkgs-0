From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: disable afalgeng on RISC-V
Date: Thu, 19 Mar 2026 03:23:37 +0000
Message-ID: <501061.c4087477911@nixpkgs.nixlore.dev>
In-Reply-To: <501061@nixpkgs.nixlore.dev>
References: <501061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501061#issuecomment-4087477911
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> True, it doesn't currently. But did it when the workaround for `isAarch64` was added in #27979 in 2017?

~~Yes it did.~~ (edit) No, It was never qemu-user. Nixpkgs's hydra.nixos.org never built with qemu-user.

The failure also looked completely different as well. We're running into a test failure. That one was a compilation failure.
