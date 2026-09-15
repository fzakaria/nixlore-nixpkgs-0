From: "rorosen" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rke2_latest: bump to rke2_1_37
Date: Tue, 15 Sep 2026 21:53:49 +0000
Message-ID: <563724.patch.7e0660fa6fe2@nixpkgs.nixlore.dev>
In-Reply-To: <563724@nixpkgs.nixlore.dev>
References: <563724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563724/commits/7e0660fa6fe248e2dca151f30897f9b0e54ef482
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/rke2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/rke2/default.nix b/pkgs/applications/networking/cluster/rke2/default.nix
index 53d195d8246b..b6a2ade730d9 100644
--- a/pkgs/applications/networking/cluster/rke2/default.nix
+++ b/pkgs/applications/networking/cluster/rke2/default.nix
@@ -14,6 +14,6 @@ rec {
   rke2_1_37 = common (import ./1_37/versions.nix) extraArgs;
 
   # Automatically set by update script, changes shouldn't be backported
-  rke2_latest = rke2_1_36;
   rke2_stable = rke2_1_36;
+  rke2_latest = rke2_1_37;
 }
