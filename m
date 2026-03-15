From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bgpq4: 1.15 -> 1.16
Date: Sun, 15 Mar 2026 20:49:12 +0000
Message-ID: <500206.patch.1af074cdefea@nixpkgs.nixlore.dev>
In-Reply-To: <500206@nixpkgs.nixlore.dev>
References: <500206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500206/commits/1af074cdefea63b43eecd72fc1b8fa38ae387e44
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bg/bgpq4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bg/bgpq4/package.nix b/pkgs/by-name/bg/bgpq4/package.nix
index 276b95752c10..e420026ddb73 100644
--- a/pkgs/by-name/bg/bgpq4/package.nix
+++ b/pkgs/by-name/bg/bgpq4/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bgpq4";
-  version = "1.15";
+  version = "1.16";
 
   src = fetchFromGitHub {
     owner = "bgp";
     repo = "bgpq4";
     tag = finalAttrs.version;
-    sha256 = "sha256-3mfFj9KoQbDe0gH7Le03N1Yds/bTEmY+OiXNaOtHkpY=";
+    sha256 = "sha256-6pUwfySR7EWr53V0kj+cHXNFYoUZphhnbTs9TVrZzVk=";
   };
 
   nativeBuildInputs = [
