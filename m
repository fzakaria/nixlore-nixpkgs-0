From: "fabiancholewinski1234" <fabiancholewinski1234@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/modules/system/boot/systemd/initrd.nix: Document environment of systemd services in stage1
Date: Wed, 29 Apr 2026 16:25:07 +0000
Message-ID: <514480.c4345575986@nixpkgs.nixlore.dev>
In-Reply-To: <514480@nixpkgs.nixlore.dev>
References: <514480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514480#issuecomment-4345575986
X-GitHub-Login: fabiancholewinski1234
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commands notable absent in the initrd:

- `xargs` from `findutils`
- `findfs` from `util-linux`
- `losetup` from `util-linux`
- `cryptsetup` from `cryptsetup`

(This is not a comprehensive list, just tools I have used in init scripts.)
