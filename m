From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-access-context-manager: 0.6.1 -> 0.6.2
Date: Tue, 27 Oct 2026 23:05:55 +0000
Message-ID: <579837.patch.a4a4f7c36d34@nixpkgs.nixlore.dev>
In-Reply-To: <579837@nixpkgs.nixlore.dev>
References: <579837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579837/commits/a4a4f7c36d34e195917f6e29f1daa218f9bed75b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-cloud-access-context-manager/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-access-context-manager/default.nix b/pkgs/development/python-modules/google-cloud-access-context-manager/default.nix
index f28fe712ab79..09d32e4c70dd 100644
--- a/pkgs/development/python-modules/google-cloud-access-context-manager/default.nix
+++ b/pkgs/development/python-modules/google-cloud-access-context-manager/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "google-cloud-access-context-manager";
-  version = "0.6.1";
+  version = "0.6.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_access_context_manager";
     inherit (finalAttrs) version;
-    hash = "sha256-TZmOSoHEJPUfbFxqrLJ9eAYRbTC1VscIrAqJw3/lGtg=";
+    hash = "sha256-1XnVPJ7mlzX8Sf9QeE6xvVAEHJ26Bru/QS3pq/BN6gE=";
   };
 
   build-system = [ setuptools ];
