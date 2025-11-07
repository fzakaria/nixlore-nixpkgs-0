From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.badauth: 0.1.4-unstable-2025-10-09 -> 0.0.20
Date: Fri, 07 Nov 2025 14:13:02 +0000
Message-ID: <459468.patch.11c5db2aceb9@nixpkgs.nixlore.dev>
In-Reply-To: <459468@nixpkgs.nixlore.dev>
References: <459468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459468/commits/11c5db2aceb9f61bbbf62309fbaf6b0c5be78178
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/badauth/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/badauth/default.nix b/pkgs/development/python-modules/badauth/default.nix
index f0c426687f56..6c4ae4a74824 100644
--- a/pkgs/development/python-modules/badauth/default.nix
+++ b/pkgs/development/python-modules/badauth/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage {
   pname = "badauth";
-  version = "0.1.4-unstable-2025-10-09";
+  version = "0.0.20";
   pyproject = true;
 
   src = fetchFromGitHub {
