From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rsync: add ssh to $PATH
Date: Sat, 25 Jul 2026 23:24:08 +0000
Message-ID: <540051.c5081014560@nixpkgs.nixlore.dev>
In-Reply-To: <540051@nixpkgs.nixlore.dev>
References: <540051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540051#issuecomment-5081014560
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cvengler @SandaruKasa `systemd.services.<name>.path` already uses the `bin` output (rather, `lib.makeBinPath` does), so `lib.getBin` is not needed here.
https://github.com/NixOS/nixpkgs/blob/b62d8df99d3dd189cd820ab402bbf42c2ad8611d/nixos/lib/systemd-lib.nix#L657-L659
