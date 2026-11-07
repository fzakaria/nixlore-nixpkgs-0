From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/gocryptfs: remove reference to old `fusermount` wrapper
Date: Sat, 07 Nov 2026 16:47:19 +0000
Message-ID: <584570.patch.f54b54db67b0@nixpkgs.nixlore.dev>
In-Reply-To: <584570@nixpkgs.nixlore.dev>
References: <584570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584570/commits/f54b54db67b05b993596e32ffabc3da3ae5689ad
X-GitHub-Login: alejo7797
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
