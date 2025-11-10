From: "gfriloux" <gfriloux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-{single,multi}-disk-zfs-image: fix references to kernel modules
Date: Mon, 10 Nov 2025 13:41:10 +0000
Message-ID: <460070.c3511727083@nixpkgs.nixlore.dev>
In-Reply-To: <460070@nixpkgs.nixlore.dev>
References: <460070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460070#issuecomment-3511727083
X-GitHub-Login: gfriloux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 : I decided to start a build on the side while doing other work, it just ended!

Result: It failed, but with another issue:
```
copying path '/nix/store/4hp6954zin39b0i8c2wfq1106s30xlp7-initrd-linux-6.12.57' to 'local'...
error: writing to file: No space left on device
copying path '/nix/store/b7ppymn1z8a2j7ajgdx70kxk9yk7gf3p-zstd-1.5.7-man' to 'local'...
error: build of '/nix/store/ldxcm37q7byxxr438vqdiw7mwd9wpp4w-nixos-system-nixos-25.11.20251109.20501b5' failed
```

So i guess that you really fixed the original issue and i am at a step that is probably bad configuration on my side on the "demo" `nix-vm` repo i published.

So thanks a lot for your work!
