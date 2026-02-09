From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/51] indradb-{client,server}: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 21:42:13 +0000
Message-ID: <488870.patch.0c45ab6670c5@nixpkgs.nixlore.dev>
In-Reply-To: <488870@nixpkgs.nixlore.dev>
References: <488870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488870/commits/0c45ab6670c5d16b97f84b0f295da2970613f06b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/database/indradb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/database/indradb/default.nix b/pkgs/development/tools/database/indradb/default.nix
index 1a6d05747099..265d5fa301b5 100644
--- a/pkgs/development/tools/database/indradb/default.nix
+++ b/pkgs/development/tools/database/indradb/default.nix
@@ -35,7 +35,7 @@ in
 
     buildAndTestSubdir = "server";
 
-    PROTOC = "${protobuf}/bin/protoc";
+    env.PROTOC = "${protobuf}/bin/protoc";
 
     nativeBuildInputs = [
       rustfmt
@@ -54,7 +54,7 @@ in
 
     cargoHash = "sha256-wehQU0EOSkxQatoViqBJwgu4LG7NsbKjVZvKE6SoOFs=";
 
-    PROTOC = "${protobuf}/bin/protoc";
+    env.PROTOC = "${protobuf}/bin/protoc";
 
     nativeBuildInputs = [
       rustfmt
