From: "wq9578" <wq9578@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS installer unable to find partition to install on
Date: Sat, 08 Nov 2025 14:40:56 +0000
Message-ID: <459769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459769
X-GitHub-Login: wq9578
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS installer is unable to find a partition to install on and shows the error message `There are no partitions to install on.` like [here](https://github.com/NixOS/nixpkgs/issues/196335), **but without a link to obtain more details**.

There is disk space left, and a free partition (/dev/sda128). The message remains, independent of whether the free partition is formatted (with btrfs) or not.

The first installation was successful onto the still existing /dev/sda2, made from the same LiveCD (current Graphical ISO image). Now I was trying to install a second NixOS in another partition as a rescue system.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/459769
