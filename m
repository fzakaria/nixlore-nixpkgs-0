From: "Sav Tripodi" <42227195+savtrip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] pre-commit: add savtrip as maintainer
Date: Wed, 22 Oct 2025 07:51:24 +0000
Message-ID: <454475.patch.d836089a2a11@nixpkgs.nixlore.dev>
In-Reply-To: <454475@nixpkgs.nixlore.dev>
References: <454475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454475/commits/d836089a2a1110abcf2c7619fa23f92be16da393
X-GitHub-Login: savtrip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pre-commit/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
index 7e5f493deb05..31ffa0a866c6 100644
--- a/pkgs/by-name/pr/pre-commit/package.nix
+++ b/pkgs/by-name/pr/pre-commit/package.nix
@@ -222,7 +222,10 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://pre-commit.com/";
     changelog = "https://github.com/pre-commit/pre-commit/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ borisbabic ];
+    maintainers = with lib.maintainers; [
+      borisbabic
+      savtrip
+    ];
     mainProgram = "pre-commit";
   };
 }
