From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer/cd-dvd/iso-image: include memtest86+ in grub menu
Date: Fri, 31 Oct 2025 04:29:54 +0000
Message-ID: <456817.c3471302931@nixpkgs.nixlore.dev>
In-Reply-To: <456817@nixpkgs.nixlore.dev>
References: <456817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456817#issuecomment-3471302931
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At some point I wonder whether we should factor out GRUB configuration generation instead of having two implementations of it (and one can't even be customized as the other can, maybe for good reason though).

(this is on my todo list, and I've got a really ugly prototype of how to do all that stuff more correctly; just need to prioritize it and clean it up)
