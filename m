From: "JeanCASPAR" <55629512+JeanCASPAR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpcleaner: 2.0.5-unstable-2025-04-25 -> 2.0.5-unstable-2026-05-11
Date: Thu, 14 May 2026 14:47:56 +0000
Message-ID: <520115.patch.765b7856a8a0@nixpkgs.nixlore.dev>
In-Reply-To: <520115@nixpkgs.nixlore.dev>
References: <520115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520115/commits/765b7856a8a0f1be94e8bdffbe79976f83d7fbb2
X-GitHub-Login: JeanCASPAR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wp/wpcleaner/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wp/wpcleaner/package.nix b/pkgs/by-name/wp/wpcleaner/package.nix
index 7e32272a2dd9..bdaeb79b0eb3 100644
--- a/pkgs/by-name/wp/wpcleaner/package.nix
+++ b/pkgs/by-name/wp/wpcleaner/package.nix
@@ -24,12 +24,12 @@ let
 in
 stdenv.mkDerivation {
   pname = "wpcleaner";
-  version = "2.0.5-unstable-2025-04-25";
+  version = "2.0.5-unstable-2026-05-11";
   src = fetchFromGitHub {
     owner = "WPCleaner";
     repo = "wpcleaner";
-    rev = "7fd357cf26349658183517658139870dd45eaedc";
-    hash = "sha256-iaAP/5Z+ghvMAn4ke7lhRqKov/3jXr0LMwbPDZ052j0=";
+    rev = "5d94f34e8aeb1d8353ec1981083acbc50eca10ee";
+    hash = "sha256-sUtaDGxoNF3EBvnDSRmFeGhceqLZxboQzU3H7MYOxP4";
   };
 
   dontConfigure = true;
