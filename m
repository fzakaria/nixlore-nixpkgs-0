From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: use (u)mount binaries from /run/wrappers/bin/
Date: Sat, 23 May 2026 15:51:01 +0000
Message-ID: <523349.c4525854715@nixpkgs.nixlore.dev>
In-Reply-To: <523349@nixpkgs.nixlore.dev>
References: <523349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523349#issuecomment-4525854715
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
$ strace -e trace=umount2 /nix/store/zca0hp2i6c5yxbaxpl6x76mxc2b0aiqm-util-linux-2.42-bin/bin/umount /home/paulg/Google\ Drive
...
umount2("Google Drive", UMOUNT_NOFOLLOW) = -1 EPERM (Operation not permitted)
```
