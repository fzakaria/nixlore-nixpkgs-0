From: "devfbe" <devfbe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lvm2: unable to resize logical volume with resizefs option
Date: Mon, 29 Dec 2025 20:37:46 +0000
Message-ID: <465633.c3697498919@nixpkgs.nixlore.dev>
In-Reply-To: <465633@nixpkgs.nixlore.dev>
References: <465633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465633#issuecomment-3697498919
X-GitHub-Login: devfbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Experiencing the same issue:

```
[root@nixafri:~]# lvreduce -L -100G --resizefs /dev/data/gentoo-home
  File system ext4 found on data/gentoo-home.
  File system size (677.32 GiB) is larger than the requested size (577.32 GiB).
  File system reduce is required using resize2fs.
  File system fsck will be run before reduce.
  Reducing file system ext4 to 577.32 GiB (619897159680 bytes) on data/gentoo-home...
  /nix/store/0s06zawwhmqq3vdf39bi94lxwdyvg705-lvm2-2.03.35-lib/libexec/lvresize_fs_helper: execvp failed: No such file or directory
  Failed to reduce file system with lvresize_fs_helper.
```
