From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kops: 1.36.2 -> 1.36.3
Date: Wed, 18 Nov 2026 15:16:30 +0000
Message-ID: <589954.patch.597b1e17136e@nixpkgs.nixlore.dev>
In-Reply-To: <589954@nixpkgs.nixlore.dev>
References: <589954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589954/commits/597b1e17136e7a8d489cbc39c5b765e0f37f4d2d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kops/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kops/default.nix b/pkgs/applications/networking/cluster/kops/default.nix
index 8becffc8a5fd..9a606c7bd7ae 100644
--- a/pkgs/applications/networking/cluster/kops/default.nix
+++ b/pkgs/applications/networking/cluster/kops/default.nix
@@ -20,8 +20,8 @@ in
   });
 
   kops_1_36 = mkKops (finalAttrs: {
-    version = "1.36.2";
-    sha256 = "sha256-XKehbH0zk07xizLPETctPBrf2NqT+dwURJqKg5568kg=";
+    version = "1.36.3";
+    sha256 = "sha256-x3erjPb/kJHKlJp2krXzvRqip70hNfAmjlhF9QIojo0=";
     rev = "v${finalAttrs.version}";
   });
 }
