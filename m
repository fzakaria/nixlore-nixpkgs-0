From: "otaconix" <otaconix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: enable on all Unix platforms
Date: Tue, 30 Jun 2026 06:34:41 +0000
Message-ID: <536759.c4840572050@nixpkgs.nixlore.dev>
In-Reply-To: <536759@nixpkgs.nixlore.dev>
References: <536759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536759#issuecomment-4840572050
X-GitHub-Login: otaconix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I'm not exactly sure how, but it seems this commit removed `aarch64-darwin` (or any other darwin platform) from the list of platforms podman builds on:~~

```
       error: Refusing to evaluate package 'podman-5.8.4' in /nix/store/gv5yl4a5a02vd286nahimzhkxmvmdygn-source/pkgs/by-name/po/podman/package.nix:197 because it is not available on the requested hostPlatform:
         hostPlatform.system = "aarch64-darwin"
         package.meta.platforms = [
           "aarch64-linux"
           "arc-linux"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "i686-linux"
           "loongarch64-linux"
           "m68k-linux"
           "sh4-linux"
           "microblaze-linux"
           "microblazeel-linux"
           "mips-linux"
           "mips64-linux"
           "mips64el-linux"
           "mipsel-linux"
           "powerpc-linux"
           "powerpc64-linux"
           "powerpc64le-linux"
           "riscv32-linux"
           "riscv64-linux"
           "s390-linux"
           "s390x-linux"
           "x86_64-linux"
         ]
         package.meta.badPlatforms = [ ]
```

EDIT: See [the comment by @rvolosatovs below](https://github.com/NixOS/nixpkgs/pull/536759#issuecomment-4841848091) for why I'm wrong :)
