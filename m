From: "rorosen" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rke2_stable: bump to rke_1_36
Date: Tue, 15 Sep 2026 21:53:48 +0000
Message-ID: <563724.patch.0b6a3dcb46cd@nixpkgs.nixlore.dev>
In-Reply-To: <563724@nixpkgs.nixlore.dev>
References: <563724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563724/commits/0b6a3dcb46cde04af990e3883606837bebb75db2
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/rke2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/rke2/default.nix b/pkgs/applications/networking/cluster/rke2/default.nix
index 4829d9c444d3..53d195d8246b 100644
--- a/pkgs/applications/networking/cluster/rke2/default.nix
+++ b/pkgs/applications/networking/cluster/rke2/default.nix
@@ -14,6 +14,6 @@ rec {
   rke2_1_37 = common (import ./1_37/versions.nix) extraArgs;
 
   # Automatically set by update script, changes shouldn't be backported
-  rke2_stable = rke2_1_35;
   rke2_latest = rke2_1_36;
+  rke2_stable = rke2_1_36;
 }
