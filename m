From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/doc: update upgrade examples for 26.11
Date: Wed, 02 Dec 2026 18:18:40 +0000
Message-ID: <596738.patch.4f55e02e22ab@nixpkgs.nixlore.dev>
In-Reply-To: <596738@nixpkgs.nixlore.dev>
References: <596738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596738/commits/4f55e02e22ab13dd8c6eebc3cfffd268342758cc
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: NotAShelf <raf@notashelf.dev>
Change-Id: I2a33c628062bb4329ce363db07dddb6c6a6a6964
(cherry picked from commit 880d524e8b10300cf31886055bc16c222da1b8ac)
---
 .../doc/manual/installation/upgrading.chapter.md | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/doc/manual/installation/upgrading.chapter.md b/nixos/doc/manual/installation/upgrading.chapter.md
index c96861002237..688f91838062 100644
--- a/nixos/doc/manual/installation/upgrading.chapter.md
+++ b/nixos/doc/manual/installation/upgrading.chapter.md
@@ -8,7 +8,7 @@ passed and a selection of packages has been built successfully
 (see `nixos/release-combined.nix` and `nixos/release-small.nix`).
 These channels are:
 
--   *Stable channels*, such as [`nixos-26.05`](https://channels.nixos.org/nixos-26.05).
+-   *Stable channels*, such as [`nixos-26.11`](https://channels.nixos.org/nixos-26.11).
     These only get conservative bug fixes and package upgrades. For
     instance, a channel update may cause the Linux kernel on your system
     to be upgraded from 4.19.34 to 4.19.38 (a minor bug fix), but not
@@ -21,7 +21,7 @@ These channels are:
     radical changes between channel updates. It's not recommended for
     production systems.
 
--   *Small channels*, such as [`nixos-26.05-small`](https://channels.nixos.org/nixos-26.05-small)
+-   *Small channels*, such as [`nixos-26.11-small`](https://channels.nixos.org/nixos-26.11-small)
     or [`nixos-unstable-small`](https://channels.nixos.org/nixos-unstable-small).
     These are identical to the stable and unstable channels described above,
     except that they contain fewer binary packages. This means they get updated
@@ -40,8 +40,8 @@ supported stable release.
 
 When you first install NixOS, you're automatically subscribed to the
 NixOS channel that corresponds to your installation source. For
-instance, if you installed from a 26.05 ISO, you will be subscribed to
-the `nixos-26.05` channel.
+instance, if you installed from a 26.11 ISO, you will be subscribed to
+the `nixos-26.11` channel.
 
 Commands below are prefixed with `#` and have to be run as root in a
 login shell:
@@ -70,16 +70,16 @@ To switch to a different NixOS channel, do
 ```
 
 (Be sure to include the `nixos` parameter at the end.) For instance, to
-use the NixOS 26.05 stable channel:
+use the NixOS 26.11 stable channel:
 
 ```ShellSession
-# nix-channel --add https://channels.nixos.org/nixos-26.05 nixos
+# nix-channel --add https://channels.nixos.org/nixos-26.11 nixos
 ```
 
 If you have a server, you may want to use the "small" channel instead:
 
 ```ShellSession
-# nix-channel --add https://channels.nixos.org/nixos-26.05-small nixos
+# nix-channel --add https://channels.nixos.org/nixos-26.11-small nixos
 ```
 
 And if you want to live on the bleeding edge:
@@ -138,5 +138,5 @@ the new generation contains a different kernel, initrd or kernel
 modules. You can also specify a channel explicitly, e.g.
 
 ```nix
-{ system.autoUpgrade.channel = "https://channels.nixos.org/nixos-26.05"; }
+{ system.autoUpgrade.channel = "https://channels.nixos.org/nixos-26.11"; }
 ```
