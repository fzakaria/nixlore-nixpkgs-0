From: "Sav Tripodi" <sav@sanico.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.copier: add savtrip as maintainer
Date: Thu, 23 Oct 2025 07:25:22 +0000
Message-ID: <454805.patch.86c3b4dc4195@nixpkgs.nixlore.dev>
In-Reply-To: <454805@nixpkgs.nixlore.dev>
References: <454805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454805/commits/86c3b4dc4195c60a7cece3017a1d44cb03e7962b
X-GitHub-Login: savtrip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/copier/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/copier/default.nix b/pkgs/development/python-modules/copier/default.nix
index ccfd20310fb3..bc0e79c3867a 100644
--- a/pkgs/development/python-modules/copier/default.nix
+++ b/pkgs/development/python-modules/copier/default.nix
@@ -79,7 +79,10 @@ buildPythonPackage rec {
     homepage = "https://copier.readthedocs.io";
     changelog = "https://github.com/copier-org/copier/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ greg ];
+    maintainers = with lib.maintainers; [
+      greg
+      savtrip
+    ];
     mainProgram = "copier";
   };
 }
