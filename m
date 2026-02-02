From: "tlxpro" <tlxpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OVMF (AAVMF): broken on nixos-unstable?
Date: Mon, 02 Feb 2026 16:12:54 +0000
Message-ID: <485220.c3836177273@nixpkgs.nixlore.dev>
In-Reply-To: <485220@nixpkgs.nixlore.dev>
References: <485220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485220#issuecomment-3836177273
X-GitHub-Login: tlxpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a bug in qemu 10.1.2. on OS X https://gitlab.com/qemu-project/qemu/-/issues/3230 which was addressed in https://gitlab.com/qemu-project/qemu/-/issues/3228.

Maybe a version bump would fix the issue.
