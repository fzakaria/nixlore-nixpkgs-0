From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add libguestfs appliance nixos
Date: Fri, 28 Nov 2025 10:10:51 +0000
Message-ID: <465581.c3588682395@nixpkgs.nixlore.dev>
In-Reply-To: <465581@nixpkgs.nixlore.dev>
References: <465581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465581#issuecomment-3588682395
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Terribly sorry about the force-push noise. Following are the new sizes:
```
$ file $(realpath ./result)/kernel
/nix/store/djwx7p80khf0y39wb5rl64xz2nxir3fb-libguestfs-appliance-nixos-1.0.0/kernel: Linux kernel x86 boot executable bzImage, version 6.12.59 (nixbld@localhost) #1-NixOS SMP PREEMPT_DYNAMIC Mon Nov 24 09:36:08 UTC 2025, RO-rootFS, swap_dev 0XB, Normal VGA

$ du -sh /nix/store/djwx7p80khf0y39wb5rl64xz2nxir3fb-libguestfs-appliance-nixos-1.0.0/root
379M    /nix/store/djwx7p80khf0y39wb5rl64xz2nxir3fb-libguestfs-appliance-nixos-1.0.0/root
```

```
$ file $(realpath ./result)/kernel
/nix/store/maam33ss0y310fdd7lb14h2i6nm0rfm3-libguestfs-appliance-nixos-1.0.0/kernel: Linux kernel ARM64 boot executable Image, little-endian, 4K pages

$ du -sh /nix/store/maam33ss0y310fdd7lb14h2i6nm0rfm3-libguestfs-appliance-nixos-1.0.0/root
401M    /nix/store/maam33ss0y310fdd7lb14h2i6nm0rfm3-libguestfs-appliance-nixos-1.0.0/root
```
