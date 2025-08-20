From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxPackages.zfs_2_3 (staging-next)
Date: Wed, 20 Aug 2025 16:59:10 +0000
Message-ID: <435293.c3207280504@nixpkgs.nixlore.dev>
In-Reply-To: <435293@nixpkgs.nixlore.dev>
References: <435293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435293#issuecomment-3207280504
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, there isn't, but ZFS's build system supports using a different compiler for the kernel modules, so that's how we should fix this.
