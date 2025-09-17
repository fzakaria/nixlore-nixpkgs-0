From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goplantuml: 1.6.2 -> 1.6.3
Date: Wed, 17 Sep 2025 02:24:11 +0000
Message-ID: <443637.patch.9813917565f3@nixpkgs.nixlore.dev>
In-Reply-To: <443637@nixpkgs.nixlore.dev>
References: <443637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443637/commits/9813917565f35abfd6722107a8287a2a30172732
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goplantuml/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goplantuml/package.nix b/pkgs/by-name/go/goplantuml/package.nix
index e901168a4a9d..9356eb279a74 100644
--- a/pkgs/by-name/go/goplantuml/package.nix
+++ b/pkgs/by-name/go/goplantuml/package.nix
@@ -5,14 +5,14 @@
 }:
 buildGoModule rec {
   pname = "goplantuml";
-  version = "1.6.2";
+  version = "1.6.3";
   src = fetchFromGitHub {
     owner = "jfeliu007";
     repo = "goplantuml";
     tag = "v${version}";
-    hash = "sha256-OnCAqws27e7WsXKmw0clH9Qek+6LNeu2UGD9sKaV4+I=";
+    hash = "sha256-+8RvifAYJv6cxIZ9sNKWNVhSNzUotGjjRjGynGqbO6o=";
   };
-  vendorHash = null;
+  vendorHash = "sha256-IVuhzjPGzPVKHpPdkX/GWItbKaz4PLyUFQAQ7RQO9/M=";
   meta = {
     changelog = "https://github.com/jfeliu007/goplantuml/releases/tag/v${version}";
     description = "PlantUML Class Diagram Generator for golang projects";
