From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] joplin-desktop: explicitly add darwin to platforms
Date: Fri, 03 Oct 2025 11:29:47 +0000
Message-ID: <448198.c3365345544@nixpkgs.nixlore.dev>
In-Reply-To: <448198@nixpkgs.nixlore.dev>
References: <448198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448198#issuecomment-3365345544
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix repl
Nix 2.31.1
Type :? for help.
nix-repl> old = builtins.getFlake "github:NixOS/nixpkgs/release-25.05"

nix-repl> new = builtins.getFlake "github:NixOS/nixpkgs/pull/448198/merge"

nix-repl> old.legacyPackages.x86_64-linux.joplin-desktop.meta.platforms
[
  "aarch64-linux"
  "armv5tel-linux"
  "armv6l-linux"
  "armv7a-linux"
  "armv7l-linux"
  "i686-linux"
  "loongarch64-linux"
  "m68k-linux"
  "microblaze-linux"
  "microblazeel-linux"
  "mips-linux"
  "mips64-linux"
  "mips64el-linux"
  "mipsel-linux"
  "powerpc64-linux"
  "powerpc64le-linux"
  "riscv32-linux"
  "riscv64-linux"
  "s390-linux"
  "s390x-linux"
  "x86_64-linux"
]

nix-repl> new.legacyPackages.x86_64-linux.joplin-desktop.meta.platforms
[
  "aarch64-linux"
  "armv5tel-linux"
  "armv6l-linux"
  "armv7a-linux"
  "armv7l-linux"
  "i686-linux"
  "loongarch64-linux"
  "m68k-linux"
  "microblaze-linux"
  "microblazeel-linux"
  "mips-linux"
  "mips64-linux"
  "mips64el-linux"
  "mipsel-linux"
  "powerpc64-linux"
  "powerpc64le-linux"
  "riscv32-linux"
  "riscv64-linux"
  "s390-linux"
  "s390x-linux"
  "x86_64-linux"
  "x86_64-darwin"
  "aarch64-darwin"
]
```
