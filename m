From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openloco: pin fmt version
Date: Sun, 16 Nov 2025 22:20:43 +0000
Message-ID: <462336.c3539422220@nixpkgs.nixlore.dev>
In-Reply-To: <462336@nixpkgs.nixlore.dev>
References: <462336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462336#issuecomment-3539422220
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this error on x86_64-linux:

```
/nix/store/lc0zky56r0097nqkng34lv7n93gqh0k1-gvfs-1.57.2/lib/gio/modules/libgvfsdbus.so: wrong ELF class: ELFCLASS64
Failed to load module: /nix/store/lc0zky56r0097nqkng34lv7n93gqh0k1-gvfs-1.57.2/lib/gio/modules/libgvfsdbus.so
```

But maybe that's non-fatal; I don't have the game files so I can't check that it would function normally anyway.
