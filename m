From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.ntfs: init at 0-unstable-2026-05-20, nixos/ntfs: add option to use new NTFS(NTFSPLUS) module
Date: Mon, 18 May 2026 08:58:54 +0000
Message-ID: <519075.c4476032710@nixpkgs.nixlore.dev>
In-Reply-To: <519075@nixpkgs.nixlore.dev>
References: <519075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519075#issuecomment-4476032710
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I'm saying that, since it's unclear whether we should have this package at all, we should start by making the NixOS module changes that would make sense for using the built-in ntfs in 7.1, like installing the userspace utilities.  There's no reason for that change to depend on whether a separately packaged kernel driver is introduced, right?
