From: "fliiiix" <fliiiix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgdboop: 1.3.2 -> 1.4.2
Date: Tue, 28 Jul 2026 07:01:27 +0000
Message-ID: <546367.c5100997583@nixpkgs.nixlore.dev>
In-Reply-To: <546367@nixpkgs.nixlore.dev>
References: <546367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546367#issuecomment-5100997583
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
@nix { "action": "setPhase", "phase": "installPhase" }
install flags: SHELL=/nix/store/c9mv5v53f7vy3wd00ah0f77k509mzmn7-bash-5.3p15/bin/bash FLATPAK_ID=fake gsettingsschemadir=/nix>
gcc -O3 -g sgdboop.c curl-helper.c gui-helper-gtk.c string-helpers.c crc.c -I/nix/store/xdwnb2v7jxhyzra0whsg8n6ppfq3h6l4-gtk+>
chmod +x SGDBoop
Built for target: linux
install -Dm755 SGDBoop -t /usr/local/bin
install: cannot create directory '/usr': Permission denied
make: *** [Makefile:48: install-linux] Error 1
```

Install failed for me with this patch :eyes: 

I learned the last 2 point in the checklist are not optional and you should check them if you read them.
