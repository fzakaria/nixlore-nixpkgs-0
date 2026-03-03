From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: quickemu: [tr, cp, chmod, etc] not found
Date: Tue, 03 Mar 2026 19:11:25 +0000
Message-ID: <496302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496302
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When `quickemu` is launched with an empty `PATH`, it fails due to a missing dependency on `coreutils`.

### Steps to reproduce

1. PATH="" quickemu --vm my-vm.conf

### Expected behaviour

quickemu should be able to run the VM using qemu/KVM.

### Screenshots

_No response_

### Relevant log output

```console
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 2599: basename: command not found
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 2606: uname: command not found
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 2620: uname: command not found
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 2625: head: command not found
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 2631: [: : integer expected
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 2817: dirname: command not found
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 2818: basename: command not found
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 2819: dirname: command not found
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 2819: realpath: command not found
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 2470: stat: command not found
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 1655: uname: command not found
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 1656: uname: command not found
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 1656: cut: command not found
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 1657: uname: command not found
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 1665: cut: command not found
Quickemu 4.9.9 using /nix/store/bi3pasa54bi5sarwa5pj8qbiv7vbksdf-qemu-10.2.1/bin/qemu-system-x86_64 v
 - Host:      running
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 1678: /.sh: Permission denied
sysctl: cannot stat /proc/sys/hw/ncpu: No such file or directory
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 334: cut: command not found
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 337: cut: command not found
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 337: sort: command not found
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 337: cut: command not found
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 337: sort: command not found
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 506: head: command not found
WARNING! Unknown CPU vendor '' - cannot verify virtualisation support.
         If virtualisation fails, check your CPU supports hardware virtualisation and it's enabled in firmware.
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 743: [: : integer expected
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 745: [: : integer expected
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 747: [: : integer expected
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 749: [: : integer expected
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 791: cat: command not found
 - CPU:
 - CPU VM:   qemu64,  Socket(s), 1 Core(s), 1 Thread(s)
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 826: tr: command not found
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 829: [: : integer expected
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 831: [: : integer expected
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 833: [: : integer expected
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 835: [: : integer expected
 - RAM VM:   2G RAM
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 899: dirname: command not found
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 899: dirname: command not found
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 870: tr: command not found
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 410: cp: command not found
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 411: chmod: command not found
 - EFI:      ERROR! /OVMF_VARS.fd is not a regular file or not writeable.
             Deleting /OVMF_VARS.fd. Please re-run quickemu.
/nix/store/j6wmmlh62n92l8skx2hmwns4gskgfjd8-quickemu-4.9.9/bin/.quickemu-wrapped: line 1047: rm: command not found
```

### Additional context

Adding `coreutils` to `PATH` fixes the problem:

```
PATH="/nix/store/m80scad7b9qzkc0cdk2i4d640ypphbmd-coreutils-full-9.10/bin" quickgui-appimage/result/bin/quickemu --vm my-vm.conf
Quickemu 4.9.9 using /nix/store/bi3pasa54bi5sarwa5pj8qbiv7vbksdf-qemu-10.2.1/bin/qemu-system-x86_64 v10.2.1
 - Host:     NixOS 26.05 (Yarara) running Linux 6.19.5 nixos-laptop
 - CPU:      AMD Ryzen 7 4800H with Radeon Graphics
 - CPU VM:   host, 1 Socket(s), 4 Core(s), 2 Thread(s)
 - RAM VM:   8G RAM
 - BOOT:     EFI (Linux), OVMF (/nix/store/bi3pasa54bi5sarwa5pj8qbiv7vbksdf-qemu-10.2.1/share/qemu/edk2-x86_64-code.fd), EFI Vars (xubuntu-25.10/OVMF_VARS.fd), SecureBoot (off).
 - Disk:     xubuntu-25.10/disk.qcow2 (16G)
 - Display:  GTK, virtio-vga-gl, GL (on), VirGL (on) @ (1280 x 800)
 - Sound:    intel-hda (hda-micro)
 - ssh:      All ssh ports have been exhausted.
 - WebDAV:   On guest: dav://localhost:9843/
 - 9P:       On guest: sudo mount -t 9p -o trans=virtio,version=9p2000.L,msize=104857600 Public-emmanuel ~/Public
 - smbd:     On guest: smb://10.0.2.4/qemu
 - Network:  User (virtio-net-pci)
 - Monitor:  On host:  socat -,echo=0,icanon=0 unix-connect:xubuntu-25.10/xubuntu-25.10-monitor.socket
 - Serial:   On host:  socat -,echo=0,icanon=0 unix-connect:xubuntu-25.10/xubuntu-25.10-serial.socket
 - Process:  Started xubuntu-25.10.conf as xubuntu-25.10 (46303)
...
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.5, NixOS, 26.05 (Yarara), 26.05.20260301.6d3b61b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/dx6m5jpd6zw41iyl9q6587kr33anafsc-source`


### Notify maintainers

- @FedX-sudo 
- @flexiondotorg 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/496302
