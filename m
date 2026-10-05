From: "A-v-e-r-y" <A-v-e-r-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: detect systemd-run version
Date: Mon, 05 Oct 2026 06:26:10 +0000
Message-ID: <569087.c5989262746@nixpkgs.nixlore.dev>
In-Reply-To: <569087@nixpkgs.nixlore.dev>
References: <569087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569087#issuecomment-5989262746
X-GitHub-Login: A-v-e-r-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested the fix on my system with `nixos-rebuild --install-bootloader boot -I nixpkgs=https://github.com/thiagokokada/nixpkgs/archive/refs/heads/nixos-rebuild-check-systemd-run-version.tar.gz` (failed before the patch, succeeds after the patch).

I have run into this same issue but cannot patch it as in order to update systemd I need to rebuild, quite the catch 22.
Any advice would be greatly appreciated 🙏
