From: "ncaq" <ncaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapper: fix path of btrfs program
Date: Sun, 29 Nov 2026 11:17:51 +0000
Message-ID: <589454.c7255014748@nixpkgs.nixlore.dev>
In-Reply-To: <589454@nixpkgs.nixlore.dev>
References: <589454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589454#issuecomment-7255014748
X-GitHub-Login: ncaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your reply.
Sorry for the late response; I've had some issues in my personal life.

Other tools may be affected as well, but this PR is a quick fix for the problem that actually broke the backup setup I built with snapper.
I also thought it would be nice if the bundled unit files at least worked.
As for a NixOS test that checks local and remote backups, I think it would belong with the module work, if we do it.

The long text is a habit of mine.
I thought being verbose would make the reasoning easier to follow.
As for `DIFFBIN` and `RMBIN`, I copied those names from the existing `package.nix`, but upstream actually uses `DIFF_BIN` and `RM_BIN`, so those existing flags have no effect.
