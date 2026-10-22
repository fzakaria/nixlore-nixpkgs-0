From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: System.map in kernel.dev makes external modules run depmod, breaking aggregateModules (v4l2loopback)
Date: Thu, 22 Oct 2026 15:29:57 +0000
Message-ID: <576406.c6344581780@nixpkgs.nixlore.dev>
In-Reply-To: <576406@nixpkgs.nixlore.dev>
References: <576406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576406#issuecomment-6344581780
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same with virtualbox:
```
pkgs.buildEnv error: two given paths contain a conflicting subpath:
  `/nix/store/lhhw73bgwhzpnx8q9mrjmnmvsdqjz82z-VirtualBox-GuestAdditions-7.2.20-6.18.57/lib/modules/6.18.57/modules.softdep' and
  `/nix/store/cmp57lyyw6zpvhfm1nczpi3m7ki1pb1k-linux-6.18.57-modules/lib/modules/6.18.57/modules.softdep'
```
