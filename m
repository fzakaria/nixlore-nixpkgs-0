From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add libguestfs appliance nixos
Date: Thu, 27 Nov 2025 12:23:28 +0000
Message-ID: <465581.c3585587744@nixpkgs.nixlore.dev>
In-Reply-To: <465581@nixpkgs.nixlore.dev>
References: <465581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465581#issuecomment-3585587744
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The resulting `root` images are fairly minimal:
```
$ file $(realpath ./result)/kernel
/nix/store/a6awrpsi5gr09pld9jlym7j18a5m36vk-libguestfs-appliance-nixos-1.0.0/kernel: Linux kernel ARM64 boot executable Image, little-endian, 4K pages

$ du -sh /nix/store/a6awrpsi5gr09pld9jlym7j18a5m36vk-libguestfs-appliance-nixos-1.0.0/root
528M    /nix/store/a6awrpsi5gr09pld9jlym7j18a5m36vk-libguestfs-appliance-nixos-1.0.0/root
```

```
$ file $(realpath ./result)/kernel
/nix/store/9w1v9l7g8300dlwbh69s5m0k0scx9y3m-libguestfs-appliance-nixos-1.0.0/kernel: Linux kernel x86 boot executable bzImage, version 6.12.59 (nixbld@localhost) #1-NixOS SMP PREEMPT_DYNAMIC Mon Nov 24 09:36:08 UTC 2025, RO-rootFS, swap_dev 0XB, Normal VGA

$ du -sh /nix/store/9w1v9l7g8300dlwbh69s5m0k0scx9y3m-libguestfs-appliance-nixos-1.0.0/root
509M    /nix/store/9w1v9l7g8300dlwbh69s5m0k0scx9y3m-libguestfs-appliance-nixos-1.0.0/root
```
