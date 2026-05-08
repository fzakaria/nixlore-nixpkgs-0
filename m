From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cockatrice: 2026-02-22-Release-2.10.3 -> 2026-05-08-Release-3.0.0
Date: Fri, 08 May 2026 22:15:47 +0000
Message-ID: <518200.patch.e77310282470@nixpkgs.nixlore.dev>
In-Reply-To: <518200@nixpkgs.nixlore.dev>
References: <518200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518200/commits/e773102824701c5c20eec329d3a060d82ebab0ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cockatrice/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cockatrice/package.nix b/pkgs/by-name/co/cockatrice/package.nix
index 30eef9c9b64b..a7420fd71091 100644
--- a/pkgs/by-name/co/cockatrice/package.nix
+++ b/pkgs/by-name/co/cockatrice/package.nix
@@ -11,13 +11,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cockatrice";
-  version = "2026-02-22-Release-2.10.3";
+  version = "2026-05-08-Release-3.0.0";
 
   src = fetchFromGitHub {
     owner = "Cockatrice";
     repo = "Cockatrice";
     rev = finalAttrs.version;
-    sha256 = "sha256-GQVdn6vUW0B9vSk7ZvSDqMNhLNe86C+/gE1n6wfQIMw=";
+    sha256 = "sha256-jLHGWtHbJTQ5Gefrnd8aUq1K3f2QzyE4YU5bW//gH4Y=";
   };
 
   nativeBuildInputs = [
