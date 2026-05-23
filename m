From: "skorpy2009" <skorpy2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluetooth: broken by unrelated commit
Date: Sat, 23 May 2026 20:34:46 +0000
Message-ID: <521528.c4526464704@nixpkgs.nixlore.dev>
In-Reply-To: <521528@nixpkgs.nixlore.dev>
References: <521528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521528#issuecomment-4526464704
X-GitHub-Login: skorpy2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix is there:
6.18:
https://github.com/NixOS/nixpkgs/commit/8bd16a6891b63143c89e67fec71d39be32dfcc7e
https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/diff/drivers/bluetooth/btmtk.c?id=v6.18.33&id2=v6.18.32

7.0:
https://github.com/NixOS/nixpkgs/commit/60084bc78f912b0d8ad2eb440cdc8d2562756e05
https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/diff/drivers/bluetooth/btmtk.c?id=v7.0.10&id2=v7.0.9
