From: "bitbloxhub" <45184892+bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pg-schema-diff: 1.0.5 -> 1.0.7
Date: Fri, 03 Jul 2026 17:12:15 +0000
Message-ID: <538167.patch.9fbff166f6f7@nixpkgs.nixlore.dev>
In-Reply-To: <538167@nixpkgs.nixlore.dev>
References: <538167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538167/commits/9fbff166f6f7c34a8d3c1aa13be7cc9fe0de17bf
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pg-schema-diff/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pg/pg-schema-diff/package.nix b/pkgs/by-name/pg/pg-schema-diff/package.nix
index 47ac0af6335b..afc9eef6896a 100644
--- a/pkgs/by-name/pg/pg-schema-diff/package.nix
+++ b/pkgs/by-name/pg/pg-schema-diff/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "pg-schema-diff";
-  version = "1.0.5";
+  version = "1.0.7";
 
   src = fetchFromGitHub {
     owner = "stripe";
     repo = "pg-schema-diff";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MNuJS9zhTbF6FY1i5fF5VhX8pa+hVaQfdAaj3CKmG50=";
+    hash = "sha256-7N9n0puEyCOq3MKXRLNAgtgrFEC4Sh9d6OK9U/h4xCQ=";
   };
 
   subPackages = [
