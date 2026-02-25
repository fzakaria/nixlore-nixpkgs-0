From: "Isabell Hauel" <hauel@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add Homepage to ark pkgs
Date: Wed, 25 Feb 2026 08:59:35 +0000
Message-ID: <493950.patch.950d11600ee0@nixpkgs.nixlore.dev>
In-Reply-To: <493950@nixpkgs.nixlore.dev>
References: <493950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493950/commits/950d11600ee06e0aa420701b967950bdd63c643d
X-GitHub-Login: Isabell-Hauel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/ark/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/gear/ark/default.nix b/pkgs/kde/gear/ark/default.nix
index 23c77e11ac02..b894550a7f9d 100644
--- a/pkgs/kde/gear/ark/default.nix
+++ b/pkgs/kde/gear/ark/default.nix
@@ -10,5 +10,8 @@ mkKdeDerivation {
     libarchive
     (libzip.override { withOpenssl = true; })
   ];
-  meta.mainProgram = "ark";
+  meta = {
+    mainProgram = "ark";
+    homepage = "https://apps.kde.org/de/ark/";
+    };
 }
