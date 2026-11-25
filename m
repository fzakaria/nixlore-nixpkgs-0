From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] golem: add bachp as maintainer
Date: Wed, 25 Nov 2026 20:42:12 +0000
Message-ID: <593270.patch.b0f956a04100@nixpkgs.nixlore.dev>
In-Reply-To: <593270@nixpkgs.nixlore.dev>
References: <593270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593270/commits/b0f956a0410070b9489fe0c939f66c85e5b0d70a
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/golem/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/golem/package.nix b/pkgs/by-name/go/golem/package.nix
index e54198300872..06ae00b2ab9f 100644
--- a/pkgs/by-name/go/golem/package.nix
+++ b/pkgs/by-name/go/golem/package.nix
@@ -113,7 +113,10 @@ rustPlatform.buildRustPackage rec {
     changelog = "https://github.com/golemcloud/golem/releases/tag/${src.tag}";
     homepage = "https://www.golem.cloud/";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ kmatasfp ];
+    maintainers = with lib.maintainers; [
+      bachp
+      kmatasfp
+    ];
     mainProgram = "golem-cli";
   };
 }
