From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjph: 0.21.4 -> 0.23.0
Date: Fri, 22 Aug 2025 03:35:33 +0000
Message-ID: <435756.patch.cf22a0463a2d@nixpkgs.nixlore.dev>
In-Reply-To: <435756@nixpkgs.nixlore.dev>
References: <435756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435756/commits/cf22a0463a2de16bf56969a512b01196d136cce4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openjph/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openjph/package.nix b/pkgs/by-name/op/openjph/package.nix
index 484c890db656..af7a36d221c7 100644
--- a/pkgs/by-name/op/openjph/package.nix
+++ b/pkgs/by-name/op/openjph/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openjph";
-  version = "0.21.4";
+  version = "0.23.0";
 
   src = fetchFromGitHub {
     owner = "aous72";
     repo = "openjph";
     rev = finalAttrs.version;
-    hash = "sha256-oURB1c1A0hSJ7mh85bMVskQSHqsKmm21h/AZtttFRlw=";
+    hash = "sha256-NczLQ8vOxFCYAuOLzeFDuPhxeJ4p46kJjvvzGeXLuUA=";
   };
 
   nativeBuildInputs = [
