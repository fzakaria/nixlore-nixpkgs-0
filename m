From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer/cd-dvd/iso-image: include memtest86+ in grub menu
Date: Wed, 29 Oct 2025 21:17:43 +0000
Message-ID: <456817.c3464091818@nixpkgs.nixlore.dev>
In-Reply-To: <456817@nixpkgs.nixlore.dev>
References: <456817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456817#issuecomment-3464091818
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At some point I wonder whether we should factor out GRUB configuration generation instead of having two implementations of it (and one can't even be customized as the other can, maybe for good reason though).
