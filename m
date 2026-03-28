From: "witchwildterror" <witchwildterror@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to locate executable 'modprobe'
Date: Sat, 28 Mar 2026 16:33:14 +0000
Message-ID: <504407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504407
X-GitHub-Login: witchwildterror
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd recently changed some units so that they don't have hardcoded paths in ExecStart (see https://github.com/systemd/systemd/commit/5b193a8e233fecd6af00d5aa6a781a5ef3dd8571). it leads to this errors during boot (although everything seems to work fine):
```
(modprobe)[455]: modprobe@configfs.service: modprobe@configfs.service: Unable to locate executable 'modprobe': No such file or dir>
(modprobe)[456]: modprobe@efi_pstore.service: modprobe@efi_pstore.service: Unable to locate executable 'modprobe': No such file or>
(modprobe)[457]: modprobe@fuse.service: modprobe@fuse.service: Unable to locate executable 'modprobe': No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504407
