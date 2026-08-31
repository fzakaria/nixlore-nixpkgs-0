From: "r0chd" <oskarrochowiak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sessiond: 0.2.0 -> 0.2.2
Date: Mon, 31 Aug 2026 11:36:43 +0000
Message-ID: <558359.patch.598d5f0f61de@nixpkgs.nixlore.dev>
In-Reply-To: <558359@nixpkgs.nixlore.dev>
References: <558359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558359/commits/598d5f0f61de793febe9726623912582ce2187a4
X-GitHub-Login: r0chd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sessiond/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/sessiond/package.nix b/pkgs/by-name/se/sessiond/package.nix
index a35fe6490db3..533e917eab1f 100644
--- a/pkgs/by-name/se/sessiond/package.nix
+++ b/pkgs/by-name/se/sessiond/package.nix
@@ -11,14 +11,14 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
   pname = "sessiond";
-  version = "0.2.0";
+  version = "0.2.2";
 
-  cargoHash = "sha256-QM5eDBSBahobqsJKFAG9eR/FvYrpVuQ3L1CXmhlIBFY=";
+  cargoHash = "sha256-qKhqteERy38UEx0T9PilmNCZnKL7s910twTd44sUc8E=";
 
   src = fetchFromTangled {
     did = "did:plc:vj3bxta3i3cp26nn46yideoh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kygJ/Hw/5tBjGCxsRLrti3L1Zcpm8y5gLpGPGsqV0VI=";
+    hash = "sha256-3cqTwXYHqHIxdgE8qs7UVECn95SAU4zD1publ0V5868=";
   };
 
   nativeBuildInputs = [
