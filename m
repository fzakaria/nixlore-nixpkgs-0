From: "bqrry4" <alexandru.panish@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] finit: 5.0-unstable rev 8451c40 -> 5.0-unstable rev 8fc4cf8
Date: Fri, 04 Dec 2026 10:30:40 +0000
Message-ID: <597452.patch.46e9e3033b85@nixpkgs.nixlore.dev>
In-Reply-To: <597452@nixpkgs.nixlore.dev>
References: <597452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597452/commits/46e9e3033b85830ce3e0a46c13f2af8c36d4db1e
X-GitHub-Login: Bqrry4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/finit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/finit/package.nix b/pkgs/by-name/fi/finit/package.nix
index 01657c01a236..abc5149cfff2 100644
--- a/pkgs/by-name/fi/finit/package.nix
+++ b/pkgs/by-name/fi/finit/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "finit";
-  version = "5.0-unstable-2026-11-14";
+  version = "5.0-unstable-2026-11-23";
 
   src = fetchFromGitHub {
     owner = "finit-project";
     repo = "finit";
-    rev = "8451c4087aeb8a51d9d1c896f85f3b933a6188a6";
-    hash = "sha256-FreDQtKemQxGbn+yvfsS8iwrpGYwQm4zIgU0Wzy21lc=";
+    rev = "8fc4cf8b4bac636633cceb5980ad3946ea96bc8c";
+    hash = "sha256-5fLpFAjqgTt0eRaTjGp0tsXjayDj4B8I2Du4MSH7Cuo=";
   };
 
   postPatch = ''
