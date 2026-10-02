From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] worktrunk-sync: 0.1.2 -> 0.2.0
Date: Fri, 02 Oct 2026 06:55:10 +0000
Message-ID: <569324.patch.25bd07673e93@nixpkgs.nixlore.dev>
In-Reply-To: <569324@nixpkgs.nixlore.dev>
References: <569324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569324/commits/25bd07673e930c3481be3fc4a2489df32d17db81
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/worktrunk-sync/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wo/worktrunk-sync/package.nix b/pkgs/by-name/wo/worktrunk-sync/package.nix
index fe46cd91f2c8..3d8e5c3973b8 100644
--- a/pkgs/by-name/wo/worktrunk-sync/package.nix
+++ b/pkgs/by-name/wo/worktrunk-sync/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "worktrunk-sync";
-  version = "0.1.2";
+  version = "0.2.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "pablospe";
     repo = "worktrunk-sync";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LGxTzXF/AWNWajH8gygbSQVpIidbArUZRaokefeD7es=";
+    hash = "sha256-ua9JPlXgO3dg3MkRvM4znwMp36fE1E/EFgZjkSKSrqQ=";
   };
 
-  cargoHash = "sha256-iClMQtyDH6SPJSaHXzOsme4uAJCoLQA9QF8EUu/FQDM=";
+  cargoHash = "sha256-RHocExKv2cbpVhD21xU1QxAnkW2WMaQIS0kG9h4pfiM=";
 
   nativeBuildInputs = [ makeWrapper ];
 
