From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaookctl: 0-unstable-2025-11-06 -> 0-unstable-2025-11-18
Date: Wed, 19 Nov 2025 12:01:37 +0000
Message-ID: <463163.patch.2fa0b9d35f54@nixpkgs.nixlore.dev>
In-Reply-To: <463163@nixpkgs.nixlore.dev>
References: <463163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463163/commits/2fa0b9d35f54308d6c3cc55a225bca2693d97a22
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaookctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yaookctl/package.nix b/pkgs/by-name/ya/yaookctl/package.nix
index 95534294a23d..4d2b30e5deb0 100644
--- a/pkgs/by-name/ya/yaookctl/package.nix
+++ b/pkgs/by-name/ya/yaookctl/package.nix
@@ -6,13 +6,13 @@
 }:
 python3.pkgs.buildPythonApplication {
   pname = "yaookctl";
-  version = "0-unstable-2025-11-06";
+  version = "0-unstable-2025-11-18";
 
   src = fetchFromGitLab {
     owner = "yaook";
     repo = "yaookctl";
-    rev = "8a4bd469e9731cccd4dc3de37f28d37247c0355c";
-    hash = "sha256-aOZ4iXGgZyTphYvS90mcqENSOMv7L5L1BkwtorR0648=";
+    rev = "cc339565b136ec9bad36f9eb3dc1b3da728cc0ec";
+    hash = "sha256-9UCF1qo6OOfOBoWqsQMxlHZNJD7OQnSFONJ+cXT0LUs=";
   };
 
   pyproject = true;
