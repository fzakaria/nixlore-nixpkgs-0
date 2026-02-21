From: "Leha44581" <Leha44581@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lvm2: unable to resize logical volume with resizefs option
Date: Sat, 21 Feb 2026 03:46:30 +0000
Message-ID: <465633.c3938096175@nixpkgs.nixlore.dev>
In-Reply-To: <465633@nixpkgs.nixlore.dev>
References: <465633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465633#issuecomment-3938096175
X-GitHub-Login: Leha44581
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here.
```
❯ sudo lvm lvreduce --resizefs -L -32G /dev/SecondaryVG/Secondary
  File system ext4 found on SecondaryVG/Secondary mounted at /home/leha44581/Stuff/SecondaryDrive.
  File system size (867.00 GiB) is larger than the requested size (835.00 GiB).
  File system reduce is required using resize2fs.
  File system unmount is needed for reduce.
  File system fsck will be run before reduce.
Continue with ext4 file system reduce steps: unmount, fsck, resize2fs? [y/n]:y
  Reducing file system ext4 to 835.00 GiB (896574423040 bytes) on SecondaryVG/Secondary...
  /nix/store/i47hyb29qbn5vgfcy2kpk28129wfh79b-lvm2-2.03.35-lib/libexec/lvresize_fs_helper: execvp failed: No such file or directory
  Failed to reduce file system with lvresize_fs_helper.
```
