From: "luvvlyjude" <luvvlyjude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.it87: install module through modules_install
Date: Sat, 07 Nov 2026 23:08:58 +0000
Message-ID: <576605.rc4504096210@nixpkgs.nixlore.dev>
In-Reply-To: <576605.patch.c580af99fe6a@nixpkgs.nixlore.dev>
References: <576605@nixpkgs.nixlore.dev> <576605.patch.c580af99fe6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576605#discussion_r4504096210
X-GitHub-Login: luvvlyjude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261107230858.nQ-j7h3St0HlRqjELzVguTg43k2R05oCP0uWVc90WWE@z>

> diff --git a/pkgs/os-specific/linux/it87/default.nix b/pkgs/os-specific/linux/it87/default.nix

```suggestion
```

nit: `MODDESTDIR` is only read by it87's own `modules_install` target. the `-C`/`M=` install flags run the kernel's `modules_install` instead using `INSTALL_MOD_PATH`/`INSTALL_MOD_DIR`, so this flag is unused and can be dropped.
