From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duf: 0.8.1 -> 0.9.0
Date: Mon, 08 Sep 2025 13:11:56 +0000
Message-ID: <441084.r3196479832@nixpkgs.nixlore.dev>
In-Reply-To: <441084@nixpkgs.nixlore.dev>
References: <441084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441084#pullrequestreview-3196479832
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Visually it's a bit of a downgrade, but it does work.

**0.8.1**
```console
$ /nix/store/3za6d33n3f8wy2r1hgf76bm9567yrlzw-duf-0.8.1/bin/duf
╭──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╮
│ 64 local devices                                                                                                                                 │
├─────────────────────────────────────────────────────────┬─────────┬────────┬────────┬───────────────────────────────┬───────┬────────────────────┤
│ MOUNTED ON                                              │    SIZE │   USED │  AVAIL │              USE%             │ TYPE  │ FILESYSTEM         │
├─────────────────────────────────────────────────────────┼─────────┼────────┼────────┼───────────────────────────────┼───────┼────────────────────┤
│ /efi                                                    │ 1022.0M │ 132.5M │ 889.5M │ [##..................]  13.0% │ vfat  │ /dev/sda1          │
│ /etc/NetworkManager/system-connections                  │  118.2G │  87.3G │  26.8G │ [##############......]  73.8% │ btrfs │ /dev/luks/combined │
│ /home/user/Desktop                                      │  118.2G │  87.3G │  26.8G │ [##############......]  73.8% │ btrfs │ /dev/luks/combined │
│ /home/user/Documents                                    │  118.2G │  87.3G │  26.8G │ [##############......]  73.8% │ btrfs │ /dev/luks/combined │
│ /home/user/Downloads                                    │  118.2G │  87.3G │  26.8G │ [##############......]  73.8% │ btrfs │ /dev/luks/combined │
│ /home/user/Music                                        │  931.5G │ 156.7G │ 773.3G │ [###.................]  16.8% │ btrfs │ /dev/sdb1          │
│ /home/user/Pictures                                     │  118.2G │  87.3G │  26.8G │ [##############......]  73.8% │ btrfs │ /dev/luks/combined │
│ /home/user/Projects                                     │  118.2G │  87.3G │  26.8G │ [##############......]  73.8% │ btrfs │ /dev/luks/combined │
│ /home/user/Public                                       │  118.2G │  87.3G │  26.8G │ [##############......]  73.8% │ btrfs │ /dev/luks/combined │
│ /home/user/Templates                                    │  118.2G │  87.3G │  26.8G │ [##############......]  73.8% │ btrfs │ /dev/luks/combined │
│ /home/user/Videos                                       │  118.2G │  87.3G │  26.8G │ [##############......]  73.8% │ btrfs │ /dev/luks/combined │
│ /nix                                                    │  118.2G │  87.3G │  26.8G │ [##############......]  73.8% │ btrfs │ /dev/luks/combined │
│ /nix/store                                              │  118.2G │  87.3G │  26.8G │ [##############......]  73.8% │ btrfs │ /dev/luks/combined │
│ /run/nixos-etc-metadata                                 │   52.0K │  52.0K │     0B │ [####################] 100.0% │ erofs │ /dev/loop0         │
│ /rw                                                     │  118.2G │  87.3G │  26.8G │ [##############......]  73.8% │ btrfs │ /dev/luks/combined │
│ /var/data                                               │  931.5G │ 156.7G │ 773.3G │ [###.................]  16.8% │ btrfs │ /dev/sdb1          │
│ /var/lib/AccountsService                                │  118.2G │  87.3G │  26.8G │ [##############......]  73.8% │ btrfs │ /dev/luks/combined │
│ /var/lib/bluetooth                                      │  118.2G │  87.3G │  26.8G │ [##############......]  73.8% │ btrfs │ /dev/luks/combined │
│ /var/lib/nixos                                          │  118.2G │  87.3G │  26.8G │ [##############......]  73.8% │ btrfs │ /dev/luks/combined │
│ /var/lib/nixos/group                                    │  118.2G │  87.3G │  26.8G │ [##############......]  73.8% │ btrfs │ /dev/luks/combined │
│ /var/lib/nixos/passwd                                   │  118.2G │  87.3G │  26.8G │ [##############......]  73.8% │ btrfs │ /dev/luks/combined │
│ /var/lib/nixos/shadow                                   │  118.2G │  87.3G │  26.8G │ [##############......]  73.8% │ btrfs │ /dev/luks/combined │
│ /var/lib/private                                        │  118.2G │  87.3G │  26.8G │ [##############......]  73.8% │ btrfs │ /dev/luks/combined │
│ /var/lib/sbctl                                          │  118.2G │  87.3G │  26.8G │ [##############......]  73.8% │ btrfs │ /dev/luks/combined │
│ /var/lib/secrets                                        │  118.2G │  87.3G │  26.8G │ [##############......]  73.8% │ btrfs │ /dev/luks/combined │
│ /var/lib/systemd                                        │  118.2G │  87.3G │  26.8G │ [##############......]  73.8% │ btrfs │ /dev/luks/combined │
│ /var/log                                                │  118.2G │  87.3G │  26.8G │ [##############......]  73.8% │ btrfs │ /dev/luks/combined │
╰─────────────────────────────────────────────────────────┴─────────┴────────┴────────┴───────────────────────────────┴───────┴────────────────────╯
╭──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╮
│ 10 special devices                                                                                                           │
├───────────────────────────────────────────┬────────┬────────┬────────┬───────────────────────────────┬──────────┬────────────┤
│ MOUNTED ON                                │   SIZE │   USED │  AVAIL │              USE%             │ TYPE     │ FILESYSTEM │
├───────────────────────────────────────────┼────────┼────────┼────────┼───────────────────────────────┼──────────┼────────────┤
│ /                                         │   2.0G │ 487.6M │   1.5G │ [####................]  23.8% │ tmpfs    │ none       │
│ /dev                                      │ 389.5M │     0B │ 389.5M │                               │ devtmpfs │ devtmpfs   │
│ /dev/shm                                  │   3.8G │ 208.7M │   3.6G │ [#...................]   5.4% │ tmpfs    │ tmpfs      │
│ /run                                      │   1.9G │   6.1M │   1.9G │ [....................]   0.3% │ tmpfs    │ tmpfs      │
│ /run/credentials/systemd-journald.service │   1.0M │     0B │   1.0M │                               │ tmpfs    │ tmpfs      │
│ /run/credentials/systemd-resolved.service │   1.0M │     0B │   1.0M │                               │ tmpfs    │ tmpfs      │
│ /run/user/1000                            │ 779.0M │ 168.0K │ 778.8M │ [....................]   0.0% │ tmpfs    │ tmpfs      │
│ /run/wrappers                             │   3.8G │   1.3M │   3.8G │ [....................]   0.0% │ tmpfs    │ tmpfs      │
│ /sys/firmware/efi/efivars                 │  99.9K │  71.5K │  23.4K │ [##############......]  71.6% │ efivarfs │ efivarfs   │
│ /tmp                                      │   6.8G │  20.0K │   6.8G │ [....................]   0.0% │ tmpfs    │ tmpfs      │
╰───────────────────────────────────────────┴────────┴────────┴────────┴───────────────────────────────┴──────────┴────────────╯
```
**0.9.0**
```console
$ /nix/store/rk51380xs6q8sp9f60b4lzg5bwcxm8br-duf-0.9.0/bin/duf                                                                                                                        
╭────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╮
│ 64 local devices                                                                                                                               │
├─────────────────────────────────────────────────────────┬─────────┬────────┬────────┬─────────────────────────────┬───────┬────────────────────┤
│ MOUNTED ON                                              │    SIZE │   USED │  AVAIL │             USE%            │ TYPE  │ FILESYSTEM         │
├─────────────────────────────────────────────────────────┼─────────┼────────┼────────┼─────────────────────────────┼───────┼────────────────────┤
│ /efi                                                    │ 1022.0M │ 132.5M │ 889.5M │ ██▌                   13.0% │ vfat  │ /dev/sda1          │
│ /etc/NetworkManager/system-connections                  │  118.2G │  87.3G │  26.7G │ ██████████████▌       73.9% │ btrfs │ /dev/luks/combined │
│ /home/user/Desktop                                      │  118.2G │  87.3G │  26.7G │ ██████████████▌       73.9% │ btrfs │ /dev/luks/combined │
│ /home/user/Documents                                    │  118.2G │  87.3G │  26.7G │ ██████████████▌       73.9% │ btrfs │ /dev/luks/combined │
│ /home/user/Downloads                                    │  118.2G │  87.3G │  26.7G │ ██████████████▌       73.9% │ btrfs │ /dev/luks/combined │
│ /home/user/Music                                        │  931.5G │ 156.7G │ 773.3G │ ███                   16.8% │ btrfs │ /dev/sdb1          │
│ /home/user/Pictures                                     │  118.2G │  87.3G │  26.7G │ ██████████████▌       73.9% │ btrfs │ /dev/luks/combined │
│ /home/user/Projects                                     │  118.2G │  87.3G │  26.7G │ ██████████████▌       73.9% │ btrfs │ /dev/luks/combined │
│ /home/user/Public                                       │  118.2G │  87.3G │  26.7G │ ██████████████▌       73.9% │ btrfs │ /dev/luks/combined │
│ /home/user/Templates                                    │  118.2G │  87.3G │  26.7G │ ██████████████▌       73.9% │ btrfs │ /dev/luks/combined │
│ /home/user/Videos                                       │  118.2G │  87.3G │  26.7G │ ██████████████▌       73.9% │ btrfs │ /dev/luks/combined │
│ /nix                                                    │  118.2G │  87.3G │  26.7G │ ██████████████▌       73.9% │ btrfs │ /dev/luks/combined │
│ /nix/store                                              │  118.2G │  87.3G │  26.7G │ ██████████████▌       73.9% │ btrfs │ /dev/luks/combined │
│ /run/nixos-etc-metadata                                 │   52.0K │  52.0K │     0B │ ████████████████████ 100.0% │ erofs │ /dev/loop0         │
│ /rw                                                     │  118.2G │  87.3G │  26.7G │ ██████████████▌       73.9% │ btrfs │ /dev/luks/combined │
│ /var/data                                               │  931.5G │ 156.7G │ 773.3G │ ███                   16.8% │ btrfs │ /dev/sdb1          │
│ /var/lib/AccountsService                                │  118.2G │  87.3G │  26.7G │ ██████████████▌       73.9% │ btrfs │ /dev/luks/combined │
│ /var/lib/bluetooth                                      │  118.2G │  87.3G │  26.7G │ ██████████████▌       73.9% │ btrfs │ /dev/luks/combined │
│ /var/lib/nixos                                          │  118.2G │  87.3G │  26.7G │ ██████████████▌       73.9% │ btrfs │ /dev/luks/combined │
│ /var/lib/nixos/group                                    │  118.2G │  87.3G │  26.7G │ ██████████████▌       73.9% │ btrfs │ /dev/luks/combined │
│ /var/lib/nixos/passwd                                   │  118.2G │  87.3G │  26.7G │ ██████████████▌       73.9% │ btrfs │ /dev/luks/combined │
│ /var/lib/nixos/shadow                                   │  118.2G │  87.3G │  26.7G │ ██████████████▌       73.9% │ btrfs │ /dev/luks/combined │
│ /var/lib/private                                        │  118.2G │  87.3G │  26.7G │ ██████████████▌       73.9% │ btrfs │ /dev/luks/combined │
│ /var/lib/sbctl                                          │  118.2G │  87.3G │  26.7G │ ██████████████▌       73.9% │ btrfs │ /dev/luks/combined │
│ /var/lib/secrets                                        │  118.2G │  87.3G │  26.7G │ ██████████████▌       73.9% │ btrfs │ /dev/luks/combined │
│ /var/lib/systemd                                        │  118.2G │  87.3G │  26.7G │ ██████████████▌       73.9% │ btrfs │ /dev/luks/combined │
│ /var/log                                                │  118.2G │  87.3G │  26.7G │ ██████████████▌       73.9% │ btrfs │ /dev/luks/combined │
╰─────────────────────────────────────────────────────────┴─────────┴────────┴────────┴─────────────────────────────┴───────┴────────────────────╯
╭───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╮
│ 10 special devices                                                                                                        │
├───────────────────────────────────────────┬────────┬────────┬────────┬────────────────────────────┬──────────┬────────────┤
│ MOUNTED ON                                │   SIZE │   USED │  AVAIL │            USE%            │ TYPE     │ FILESYSTEM │
├───────────────────────────────────────────┼────────┼────────┼────────┼────────────────────────────┼──────────┼────────────┤
│ /                                         │   2.0G │ 488.3M │   1.5G │ ████▌                23.8% │ tmpfs    │ none       │
│ /dev                                      │ 389.5M │     0B │ 389.5M │                       0.0% │ devtmpfs │ devtmpfs   │
│ /dev/shm                                  │   3.8G │ 208.7M │   3.6G │ █                     5.4% │ tmpfs    │ tmpfs      │
│ /run                                      │   1.9G │   6.1M │   1.9G │                       0.3% │ tmpfs    │ tmpfs      │
│ /run/credentials/systemd-journald.service │   1.0M │     0B │   1.0M │                       0.0% │ tmpfs    │ tmpfs      │
│ /run/credentials/systemd-resolved.service │   1.0M │     0B │   1.0M │                       0.0% │ tmpfs    │ tmpfs      │
│ /run/user/1000                            │ 779.0M │ 304.0K │ 778.7M │                       0.0% │ tmpfs    │ tmpfs      │
│ /run/wrappers                             │   3.8G │   1.3M │   3.8G │                       0.0% │ tmpfs    │ tmpfs      │
│ /sys/firmware/efi/efivars                 │  99.9K │  71.5K │  23.4K │ ██████████████       71.6% │ efivarfs │ efivarfs   │
│ /tmp                                      │   6.8G │  24.0K │   6.8G │                       0.0% │ tmpfs    │ tmpfs      │
╰───────────────────────────────────────────┴────────┴────────┴────────┴────────────────────────────┴──────────┴────────────╯
```

Reviewed-by: SigmaSquadron <SigmaSquadron@users.noreply.github.com>
