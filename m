From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add miniharinn
Date: Tue, 03 Feb 2026 17:23:17 +0000
Message-ID: <486615.patch.7f8f27db0d2b@nixpkgs.nixlore.dev>
In-Reply-To: <486615@nixpkgs.nixlore.dev>
References: <486615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486615/commits/7f8f27db0d2be44177705f67b1088c569f3782ce
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix   | 6 ++++++
 pkgs/by-name/pl/plezy/package.nix | 5 ++++-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c1f632d50fc3..d509090667d0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17394,6 +17394,12 @@
     githubId = 66798382;
     name = "Sebastian Maximilian Scherthan";
   };
+  miniharinn = {
+    name = "Harinn";
+    github = "MiniHarinn";
+    githubId = 52773156;
+    email = "prinn.dev@pm.me";
+  };
   minijackson = {
     email = "minijackson@riseup.net";
     github = "minijackson";
diff --git a/pkgs/by-name/pl/plezy/package.nix b/pkgs/by-name/pl/plezy/package.nix
index 2471a9129fe3..eea4b7a76557 100644
--- a/pkgs/by-name/pl/plezy/package.nix
+++ b/pkgs/by-name/pl/plezy/package.nix
@@ -154,7 +154,10 @@ flutter338.buildFlutterApplication rec {
     homepage = "https://github.com/edde746/plezy";
     mainProgram = "plezy";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ mio ];
+    maintainers = with lib.maintainers; [
+      mio
+      miniharinn
+    ];
     platforms = lib.platforms.linux;
   };
 }
