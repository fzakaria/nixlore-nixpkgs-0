From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ERR_PNPM_NO_OFFLINE_TARBALL for various PNPM packages
Date: Mon, 28 Jul 2025 19:20:30 +0000
Message-ID: <426636.c3128846912@nixpkgs.nixlore.dev>
In-Reply-To: <426636@nixpkgs.nixlore.dev>
References: <426636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426636#issuecomment-3128846912
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have tried to compare the outputs by trimming everything away except the node_modules, but couldn't spot any difference, but I have been juggling a lot, so might have done the comparison wrong. This is where I'm currently at.

Great find, thanks for your research!

> So something with the refactoring caused the patchShebangs call to produce a different output that caused pnpm to fail for only some dependencies.

(I know I already mentioned this, but) It doesn't fail for only some dependencies, but also on only some machines: building `renovate` works on my main machine, but fails on my testing VM (which runs on a simplified config of my main machine) and it fails on Hydra
