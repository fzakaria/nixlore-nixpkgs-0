From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-c8y-cli: 2.59.0 -> 2.60.0
Date: Tue, 08 Dec 2026 21:10:12 +0000
Message-ID: <599570.patch.413c49fc6ecd@nixpkgs.nixlore.dev>
In-Reply-To: <599570@nixpkgs.nixlore.dev>
References: <599570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599570/commits/413c49fc6ecd1b6f9e045c80eaf8fb6f9319f90c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-c8y-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/go-c8y-cli/package.nix b/pkgs/by-name/go/go-c8y-cli/package.nix
index ef0d1384a20d..38eb03d6fd33 100644
--- a/pkgs/by-name/go/go-c8y-cli/package.nix
+++ b/pkgs/by-name/go/go-c8y-cli/package.nix
@@ -11,14 +11,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-c8y-cli";
-  version = "2.59.0";
+  version = "2.60.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "reubenmiller";
     repo = "go-c8y-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-67e6mieFnHqvtAlFSk1eKzJ9AT97z/ng/piDcZ6i+zU=";
+    hash = "sha256-a4OuPZu8SQE98R9kR7aJz/3fCGubnrGylDNBS8cu0yY=";
   };
 
   vendorHash = "sha256-ZmVrEaCj0AphqThXSoTrPYoOPGJZ4EhXe6HLu3fOR7Y=";
