From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gf: 0-unstable-2026-05-03 -> 0-unstable-2026-06-16
Date: Tue, 16 Jun 2026 23:18:38 +0000
Message-ID: <532492.patch.2fcdff762a54@nixpkgs.nixlore.dev>
In-Reply-To: <532492@nixpkgs.nixlore.dev>
References: <532492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532492/commits/2fcdff762a548f9b4472bc5882640552ad6f700c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gf/gf/package.nix b/pkgs/by-name/gf/gf/package.nix
index a86e316e8c70..ffbac9d48f2b 100644
--- a/pkgs/by-name/gf/gf/package.nix
+++ b/pkgs/by-name/gf/gf/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation {
   pname = "gf";
-  version = "0-unstable-2026-05-03";
+  version = "0-unstable-2026-06-16";
 
   src = fetchFromGitHub {
     repo = "gf";
     owner = "nakst";
-    rev = "46174e9b25850c9898ca0c2de90af31ad83122d7";
-    hash = "sha256-UnMpV9RCDsJEDBj4/gypzYFhR4IqEVKYKLpvrLlTGaA=";
+    rev = "1c04ed95d45d49fb4b06cbc620c61acd58818977";
+    hash = "sha256-42uB2HVJaEXgjA+/iUrML6biUOqj9b7mCQfSrj/nKvw=";
   };
 
   nativeBuildInputs = [
