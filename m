From: "freekvh" <freekvh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obsidian: Window is empty
Date: Mon, 02 Nov 2026 09:13:33 +0000
Message-ID: <578970.c6573363381@nixpkgs.nixlore.dev>
In-Reply-To: <578970@nixpkgs.nixlore.dev>
References: <578970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578970#issuecomment-6573363381
X-GitHub-Login: freekvh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this issue too, `rm -rf "$HOME/.config/obsidian/"{Cache,"Code Cache",GPUCache}` got it working again, indeed

Obsidian 1.14.5 (NixOS unstable [though issue was also present on stable], rest of system is on NixOS current stable (26.05), Gnome 50, Wayland.)

$ nix-store -q --references $(which obsidian)
/nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57
/nix/store/nnm9gdr70ihc6zc9298mzz8jpcgaciql-bash-5.3p20
/nix/store/mxck1k73lpbm9lc4imw5fpz8mq3asxi2-electron-43.8.3
/nix/store/4nnrzx6icxz2rnv090i0r4f4lhbx1dv1-obsidian-1.14.5
