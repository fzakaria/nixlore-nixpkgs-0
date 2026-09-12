From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: restore 9p support for darwin; add darwin.linux-builder back to release blocker
Date: Sat, 12 Sep 2026 08:41:20 +0000
Message-ID: <562444.c5644802345@nixpkgs.nixlore.dev>
In-Reply-To: <562444@nixpkgs.nixlore.dev>
References: <562444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562444#issuecomment-5644802345
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That requires nested virtualization to run NixOS tests, which is slow (at least on x86 - I confess I haven't tested it on Apple Silicon) and only available on recent hardware.

FWIW I have used this functionality frequently with upstream NixOS tests while working on Nixpkgs contributions.
