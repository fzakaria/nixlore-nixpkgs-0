From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: disable afalgeng on RISC-V
Date: Wed, 18 Mar 2026 16:40:16 +0000
Message-ID: <501061.r3969286547@nixpkgs.nixlore.dev>
In-Reply-To: <501061@nixpkgs.nixlore.dev>
References: <501061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501061#pullrequestreview-3969286547
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Most likely a qemu-user limitation. I don't think it's right to add hacks these kind of stuff, but I acknowledge that we don't have a good way in Nix of handling scheduling things to slower machines / full system emulators vs faster qemu-user. Non-hash-affecting derivation metadata would help.

If it's not that, or that enough people think it's worth changing, I'm open to changing my mind, but at least the reason need to be clearly described rather than something so vague like "not available in the sandbox" with PR description leading to unrelated causes.
