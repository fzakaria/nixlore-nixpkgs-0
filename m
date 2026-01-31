From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-init: do not use chroot to resolve path in another root
Date: Sat, 31 Jan 2026 20:04:40 +0000
Message-ID: <485656.c3829237888@nixpkgs.nixlore.dev>
In-Reply-To: <485656@nixpkgs.nixlore.dev>
References: <485656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485656#issuecomment-3829237888
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we want to rename the `chroot-realpath` binary, since it doesn't actually do a chroot anymore now? Or maybe it's not worth the trouble and we just keep the old name.
