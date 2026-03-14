From: "libewa" <libewa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: snbk: findmount uses absolute path to /usr/bin
Date: Sat, 14 Mar 2026 17:37:52 +0000
Message-ID: <499786.c4060953921@nixpkgs.nixlore.dev>
In-Reply-To: <499786@nixpkgs.nixlore.dev>
References: <499786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499786#issuecomment-4060953921
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same thing happens with `/usr/sbin/btrfs` when running `snbk list` to list snapshots:
```
Sa 14 Mär 2026 18:36:42 CET <3> SystemCmd.cc(doWait):238 command "/usr/sbin/btrfs subvolume show -- /home/.snapshots/1/snapshot" not found
Sa 14 Mär 2026 18:36:42 CET <3> CmdBtrfs.cc(CmdBtrfsSubvolumeShow):167 command '/usr/sbin/btrfs subvolume show -- /home/.snapshots/1/snapshot' failed: 127
'btrfs subvolume show' failed
Running list failed for 1 of 1 backup config.
```
