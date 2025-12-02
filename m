From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podofo: 1.0.2 -> 1.0.3
Date: Tue, 02 Dec 2025 16:05:57 +0000
Message-ID: <467184.patch.9b5745a5575e@nixpkgs.nixlore.dev>
In-Reply-To: <467184@nixpkgs.nixlore.dev>
References: <467184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467184/commits/9b5745a5575ef613ede7d94d3ec757486061bade
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 749e29cc9851b15fedade34bbfea2b9e28086ebe)
---
 pkgs/by-name/po/podofo_1_0/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/podofo_1_0/package.nix b/pkgs/by-name/po/podofo_1_0/package.nix
index 307f2d745405..09c2c3fc4950 100644
--- a/pkgs/by-name/po/podofo_1_0/package.nix
+++ b/pkgs/by-name/po/podofo_1_0/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "podofo";
-  version = "1.0.2";
+  version = "1.0.3";
 
   src = fetchFromGitHub {
     owner = "podofo";
     repo = "podofo";
     rev = finalAttrs.version;
-    hash = "sha256-mWomK+efiq2oLnYdLSWpqwtSd0WNVU1DsYmDHierQ64=";
+    hash = "sha256-BJSQkcaE3oKq7ojJgfPyvOphw7pq+ilEIVIxaoIcdXw=";
   };
 
   outputs = [
