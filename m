From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.google-cloud-core: add sarahec as maintainer
Date: Tue, 01 Dec 2026 00:35:05 +0000
Message-ID: <595880.patch.7bb362a18a1f@nixpkgs.nixlore.dev>
In-Reply-To: <595880@nixpkgs.nixlore.dev>
References: <595880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595880/commits/7bb362a18a1fc89fe035c9b54d70292efa6aa621
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/google-cloud-core/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/google-cloud-core/default.nix b/pkgs/development/python-modules/google-cloud-core/default.nix
index ac8cec7a95f1..6a35db719795 100644
--- a/pkgs/development/python-modules/google-cloud-core/default.nix
+++ b/pkgs/development/python-modules/google-cloud-core/default.nix
@@ -74,6 +74,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/googleapis/google-cloud-python/tree/main/packages/google-cloud-core";
     changelog = "https://github.com/googleapis/google-cloud-python/blob/google-cloud-core-v${version}/packages/google-cloud-core/CHANGELOG.md";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ sarahec ];
   };
 }
