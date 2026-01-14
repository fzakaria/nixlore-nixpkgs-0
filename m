From: "gusjengis" <anthony.j.green@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] hyprlog: added gusjengis to the list of maintainers
Date: Wed, 14 Jan 2026 05:24:02 +0000
Message-ID: <479935.patch.9f07d5df59d6@nixpkgs.nixlore.dev>
In-Reply-To: <479935@nixpkgs.nixlore.dev>
References: <479935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479935/commits/9f07d5df59d67e45f418f5c951c9100e39d824c3
X-GitHub-Login: gusjengis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     | 6 ++++++
 pkgs/by-name/hy/hyprlog/package.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cbb68a96f28c..da174ba3040d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10009,6 +10009,12 @@
     githubId = 28863828;
     name = "guserav";
   };
+  gusjengis = {
+    name = "Anthony Green";
+    email = "anthony.j.green@outlook.com";
+    github = "gusjengis";
+    githubId = 107908374;
+  };
   guttermonk = {
     github = "guttermonk";
     githubId = 4753752;
diff --git a/pkgs/by-name/hy/hyprlog/package.nix b/pkgs/by-name/hy/hyprlog/package.nix
index 86edfadb252c..564b7eac4bc5 100644
--- a/pkgs/by-name/hy/hyprlog/package.nix
+++ b/pkgs/by-name/hy/hyprlog/package.nix
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage rec {
     description = "Hyprland focus/activity logger";
     homepage = "https://github.com/gusjengis/hyprlog";
     license = licenses.mit;
-    maintainers = [ maintainers.gusjengis ];
+    maintainers = with lib.maintainers; [ gusjengis ];
     mainProgram = "hyprlog";
     platforms = platforms.linux;
   };
