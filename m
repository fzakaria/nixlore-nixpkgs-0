From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/limine: Failed to install bootloader
Date: Mon, 23 Feb 2026 04:03:08 +0000
Message-ID: <493017.c3942487497@nixpkgs.nixlore.dev>
In-Reply-To: <493017@nixpkgs.nixlore.dev>
References: <493017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493017#issuecomment-3942487497
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's caused by:
https://github.com/rhboot/efibootmgr/blob/c3f9f0534e32158f62c43564036878b93b9e0fd6/src/efibootmgr.c#L1888-L1893
