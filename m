From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] nixos/tests/gocryptfs: remove reference to old `fusermount` wrapper
Date: Sat, 02 May 2026 12:15:11 +0000
Message-ID: <515858.patch.f54b54db67b0@nixpkgs.nixlore.dev>
In-Reply-To: <515858@nixpkgs.nixlore.dev>
References: <515858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515858/commits/f54b54db67b05b993596e32ffabc3da3ae5689ad
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gocryptfs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/gocryptfs.nix b/nixos/tests/gocryptfs.nix
index 763e1c1407fa..055baaeec284 100644
--- a/nixos/tests/gocryptfs.nix
+++ b/nixos/tests/gocryptfs.nix
@@ -38,7 +38,7 @@
 
     # Drop a canary file and unmount
     machine.succeed("echo success > /plain/data.txt")
-    machine.succeed("fusermount -u /plain")
+    machine.succeed("fusermount3 -u /plain")
 
     # Switch to a specialisation that has this in /etc/fstab
     machine.succeed("/run/current-system/specialisation/fstab-test/bin/switch-to-configuration switch")
