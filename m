From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gf: 0-unstable-2025-12-25 -> 0-unstable-2025-12-31
Date: Fri, 02 Jan 2026 06:19:12 +0000
Message-ID: <476139.patch.93dc53d1294f@nixpkgs.nixlore.dev>
In-Reply-To: <476139@nixpkgs.nixlore.dev>
References: <476139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476139/commits/93dc53d1294f2147e6f9f7a2ca4aef5cb6a6e88c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gf/gf/package.nix b/pkgs/by-name/gf/gf/package.nix
index 78f7413b4148..620bc0e4d4ca 100644
--- a/pkgs/by-name/gf/gf/package.nix
+++ b/pkgs/by-name/gf/gf/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation {
   pname = "gf";
-  version = "0-unstable-2025-12-25";
+  version = "0-unstable-2025-12-31";
 
   src = fetchFromGitHub {
     repo = "gf";
     owner = "nakst";
-    rev = "a8c0fb67756c043d63832c008e3ad12132b121cb";
-    hash = "sha256-OJE51lVkHWAgo7u/SX46s3pzQBeMW3zViiXJnB86bpo=";
+    rev = "9a5dbcc90dc9ca9580f6ce2854cd67e2e507b0c1";
+    hash = "sha256-+1ERc7mQCwaov+NdL1cdIZeDtHr4wkuLHaSdR8w5u40=";
   };
 
   nativeBuildInputs = [
