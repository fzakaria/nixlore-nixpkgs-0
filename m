From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockpit: add plugin system; cockpit-zfs: init at 1.2.12-2
Date: Sun, 30 Nov 2025 20:54:01 +0000
Message-ID: <465963.c3593361473@nixpkgs.nixlore.dev>
In-Reply-To: <465963@nixpkgs.nixlore.dev>
References: <465963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465963#issuecomment-3593361473
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, I went too fast the app is now broken :laughing: : 
```
[root@jonquille:~]# journalctl -af | grep cockpit_zfs_getdisks
nov. 30 21:53:14 jonquille cockpit_zfs_getdisks[2328673]: DEBUG: Syslog handler attached via /dev/log
nov. 30 21:53:14 jonquille cockpit_zfs_getdisks[2328673]: INFO: ================================================================================
nov. 30 21:53:14 jonquille cockpit_zfs_getdisks[2328673]: INFO: Starting a new run of get-disks script
nov. 30 21:53:14 jonquille cockpit_zfs_getdisks[2328673]: INFO: Boot ancestor/bootlike base devices: ['/dev/sda']
nov. 30 21:53:14 jonquille cockpit_zfs_getdisks[2328673]: INFO: Skipping boot-ancestor drive (lsblk): /dev/sda
nov. 30 21:53:14 jonquille cockpit_zfs_getdisks[2328673]: ERROR: smartctl exception: [Errno 2] No such file or directory: 'smartctl'
nov. 30 21:53:14 jonquille cockpit_zfs_getdisks[2328673]: ERROR: smartctl exception: [Errno 2] No such file or directory: 'smartctl'
nov. 30 21:53:14 jonquille cockpit_zfs_getdisks[2328673]: ERROR: smartctl exception: [Errno 2] No such file or directory: 'smartctl'
nov. 30 21:53:14 jonquille cockpit_zfs_getdisks[2328673]: ERROR: smartctl exception: [Errno 2] No such file or directory: 'smartctl'
nov. 30 21:53:14 jonquille cockpit_zfs_getdisks[2328673]: INFO: Disks discovered via lsblk: 4
nov. 30 21:53:14 jonquille cockpit_zfs_getdisks[2328673]: INFO: Boot ancestor/bootlike base devices: ['/dev/sda']
nov. 30 21:53:14 jonquille cockpit_zfs_getdisks[2328673]: ERROR: Exception in get_lsdev_disks: [Errno 2] No such file or directory: 'lsdev'
nov. 30 21:53:14 jonquille cockpit_zfs_getdisks[2328673]: INFO: Boot ancestor/bootlike base devices: ['/dev/sda']
nov. 30 21:53:14 jonquille cockpit_zfs_getdisks[2328673]: INFO: Total disks discovered: 4
```
