From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] clairvoyant: 3.1.12 -> 3.1.14
Date: Sat, 07 Nov 2026 15:11:30 +0000
Message-ID: <584533.patch.14b6c7cc9d6d@nixpkgs.nixlore.dev>
In-Reply-To: <584533@nixpkgs.nixlore.dev>
References: <584533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584533/commits/14b6c7cc9d6d826b273bc5af5c907b1c7467cafb
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/cassidyjames/clairvoyant/releases/tag/3.1.14

diff: https://github.com/cassidyjames/clairvoyant/compare/3.1.12...3.1.14
---
 pkgs/by-name/cl/clairvoyant/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clairvoyant/package.nix b/pkgs/by-name/cl/clairvoyant/package.nix
index 4a1f59df74fb..ac5fb11a2c6c 100644
--- a/pkgs/by-name/cl/clairvoyant/package.nix
+++ b/pkgs/by-name/cl/clairvoyant/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clairvoyant";
-  version = "3.1.12";
+  version = "3.1.14";
 
   src = fetchFromGitHub {
     owner = "cassidyjames";
     repo = "clairvoyant";
     rev = finalAttrs.version;
-    hash = "sha256-3TdtSa8RQkeUvw+oesHruyy7S/WnsX7FXWnDLowbEkg=";
+    hash = "sha256-yO1eYtORuYLdP/Z/wGx1Crt+TmtaIuC6Yy6xYY9tuzk=";
   };
 
   nativeBuildInputs = [
