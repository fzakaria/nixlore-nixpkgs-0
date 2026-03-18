From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: disable afalgeng on RISC-V
Date: Wed, 18 Mar 2026 16:42:39 +0000
Message-ID: <501061.r3969306785@nixpkgs.nixlore.dev>
In-Reply-To: <501061@nixpkgs.nixlore.dev>
References: <501061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501061#pullrequestreview-3969306785
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Most likely a qemu-user limitation, based on my guess and chat on Matrix.

I don't think it's right to add hacks these kind of stuff, but I acknowledge that we don't have a good way in Nix of handling scheduling things to slower machines / full system emulators vs faster qemu-user. Non-hash-affecting derivation metadata would help.

If other people think it's worth adding a hack for, I'm open to changing my mind, but at least the reason need to be clearly described rather than something so vague like "not available in the sandbox" with PR description linking to unrelated investigatiom.

Or if it's not qemu-user, then what exactly is broken still needs to be described.
