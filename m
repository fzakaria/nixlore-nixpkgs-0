From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS fails to boot
Date: Sun, 25 Oct 2026 17:26:07 +0000
Message-ID: <578910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/578910
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
692            26.11.20261023.3ec6363 6.18.58 (not working)    
685            26.11.20261020.02c087f 6.18.57 (not working)    
684 (current)  26.11.20261015.fe13242 6.18.56  
```

- I do NOT have secure boot enabled.
- did NOT change any config from generation 684 to 685, just simple update
- even the latest generation 692 `26.11.20261023.3ec6363` is not working
- Getting these errors when booting

```
[    2.319212] systemd[1]: Failed to insert module 'autofs4': Key was rejected by service
Booting initrd of NixOS 26.11 (Zokar) (initrd)...
[    2.791045] systemd[1]: bpf-restrict-fs: Failed to load BPF object: Invalid argument
[  OK  ] Created slice Slice /system/modprobe.
[  OK  ] Created slice Slice /system/systemd-cryptsetup.
[  OK  ] Started Dispatch Password Requests to Console Directory Watch.
         Expecting device /dev/disk/by-partlabel/luks...
         Expecting device /dev/mapper/crypted...
[  OK  ] Reached target Path Units.
[  OK  ] Reached target Slice Units.
[  OK  ] Reached target Swaps.
[  OK  ] Listening on D-Bus System Message Bus Socket.
[  OK  ] Listening on Journal Socket (/dev/log).
[  OK  ] Listening on Journal Sockets.
[  OK  ] Listening on udev Kernel Socket.
[  OK  ] Listening on udev Varlink Socket.
[  OK  ] Reached target Socket Units.
         Starting Create List of Static Device Nodes...
         Starting Load Kernel Module configfs...
         Starting Journal Service...
         Starting Load Kernel Modules...
         Starting Coldplug All udev Devices...
[  OK  ] Finished Load Kernel Module configfs.
[  OK  ] Finished Create List of Static Device Nodes.
         Starting Create Static Device Nodes in /dev gracefully...
[  OK  ] Finished Create Static Device Nodes in /dev gracefully.
         Starting Create Static Device Nodes in /dev...
[  OK  ] Finished Create Static Device Nodes in /dev.
[ 2.846701] systemd[1]: Failed to start Load Kernel Modules.
[FAILED] Failed to start Load Kernel Modules.
See 'systemctl status systemd-modules-load.service' for details.
         Starting Apply Kernel Variables...
[  OK  ] Finished Create Static Device Nodes in /dev.
[  OK  ] Reached target Preparation for Local File Systems.
[  OK  ] Reached target Local File Systems.
         Starting Rule-based Manager for Device Events and Files...
[  OK  ] Finished Apply Kernel Variables.
[  OK  ] Started Journal Service.
         Starting Create System Files and Directories...
[  OK  ] Started Rule-based Manager for Device Events and Files.
[  OK  ] Finished Create System Files and Directories.
[  OK  ] Finished Coldplug All udev Devices.
         Starting Virtual Console Setup...
[  OK  ] Reached target Trusted Platform Module.
[  OK  ] Finished Virtual Console Setup.
[ ***  ] (2 of 2) A start job is running for /dev/disk/by-partlabel/luks (50s / 1min 30s)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/578910
