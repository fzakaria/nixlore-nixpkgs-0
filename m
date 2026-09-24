From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-enter: allow to work from initrd
Date: Thu, 24 Sep 2026 20:31:09 +0000
Message-ID: <566628.c5821761658@nixpkgs.nixlore.dev>
In-Reply-To: <566628@nixpkgs.nixlore.dev>
References: <566628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566628#issuecomment-5821761658
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could expand the check to exclude any `/` mountpoint already set `private` (not just fsType=rootfs) but I can't think of any other situation where the remount would fail.
