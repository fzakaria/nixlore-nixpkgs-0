From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] cq: fix changelog url
Date: Wed, 29 Apr 2026 18:41:30 +0000
Message-ID: <514815.patch.cdb091f343b3@nixpkgs.nixlore.dev>
In-Reply-To: <514815@nixpkgs.nixlore.dev>
References: <514815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514815/commits/cdb091f343b3a5d6e5e2cfc2764f29fd955b3f7e
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cq/cq/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cq/cq/package.nix b/pkgs/by-name/cq/cq/package.nix
index aa96298e53cd..7348e14c066d 100644
--- a/pkgs/by-name/cq/cq/package.nix
+++ b/pkgs/by-name/cq/cq/package.nix
@@ -35,7 +35,7 @@ buildGraalvmNativeImage (finalAttrs: {
   meta = {
     description = "Clojure Query: A Command-line Data Processor for JSON, YAML, EDN, XML and more";
     homepage = "https://github.com/markus-wa/cq";
-    changelog = "https://github.com/markus-wa/cq/releases/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/markus-wa/cq/releases/tag/${finalAttrs.version}";
     license = lib.licenses.epl20;
     maintainers = [ ];
     platforms = lib.platforms.unix;
