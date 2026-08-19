From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_latest.opensnitch-ebpf: patch to fix build
Date: Wed, 19 Aug 2026 01:18:41 +0000
Message-ID: <554002.c5336312743@nixpkgs.nixlore.dev>
In-Reply-To: <554002@nixpkgs.nixlore.dev>
References: <554002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554002#issuecomment-5336312743
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like opensnitch is using clang after all and a change in https://github.com/torvalds/linux/commit/aef4dfa790b22d8052cfb78044eadbe03c876c39 caused the new error after 7.2-rc1. After a bit more googling it seems we can avoid the patch with something like #554144
