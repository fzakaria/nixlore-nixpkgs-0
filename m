From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clairvoyant: 3.1.12 -> 3.1.14
Date: Fri, 27 Nov 2026 09:01:33 +0000
Message-ID: <594026.patch.f415cbccc570@nixpkgs.nixlore.dev>
In-Reply-To: <594026@nixpkgs.nixlore.dev>
References: <594026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594026/commits/f415cbccc5708e743e331bd876b9b6b8f79599f1
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cassidyjames/clairvoyant/compare/3.1.12...3.1.14

Changelog: https://github.com/cassidyjames/clairvoyant/releases/tag/3.1.14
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
