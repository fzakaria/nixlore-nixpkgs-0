From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-ktop: 0.7.9 -> 0.8.0
Date: Wed, 09 Dec 2026 09:24:50 +0000
Message-ID: <599763.patch.b14b1583a29c@nixpkgs.nixlore.dev>
In-Reply-To: <599763@nixpkgs.nixlore.dev>
References: <599763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599763/commits/b14b1583a29c117a37e823739a40b44f0280454a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl-ktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ku/kubectl-ktop/package.nix b/pkgs/by-name/ku/kubectl-ktop/package.nix
index 7a787c2f93ad..e43288169a2b 100644
--- a/pkgs/by-name/ku/kubectl-ktop/package.nix
+++ b/pkgs/by-name/ku/kubectl-ktop/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubectl-ktop";
-  version = "0.7.9";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "vladimirvivien";
     repo = "ktop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-owySWr0vXYBGFJlUpQdODfVLo6jcdSQiO73bU926Qmg=";
+    hash = "sha256-I/YovtEswqjAIWk3X7HS+VUD4N5kjzOa+F2TXY+DZ2c=";
   };
 
   vendorHash = "sha256-wacVcZi6kJ1LGi4vv+ScZKKNt7qxi4uqNLcQjjyKzIs=";
