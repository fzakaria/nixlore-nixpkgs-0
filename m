From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: restic: --no-cache option is not working
Date: Sun, 04 Jan 2026 06:00:10 +0000
Message-ID: <475016.c3707767356@nixpkgs.nixlore.dev>
In-Reply-To: <475016@nixpkgs.nixlore.dev>
References: <475016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475016#issuecomment-3707767356
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I use the `--no-cache` option in `extraBackupArgs`, cache creation should be disabled.

Well, that directory is being created by systemd because of https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/backup/restic.nix#L467

But it should probably be empty, so not a big concern, just a small cosmetic thing.
