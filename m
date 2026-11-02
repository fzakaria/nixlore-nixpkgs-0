From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postfix-tlspol: 1.14.4 -> 1.14.5
Date: Mon, 02 Nov 2026 19:07:07 +0000
Message-ID: <582357.patch.1816613514bb@nixpkgs.nixlore.dev>
In-Reply-To: <582357@nixpkgs.nixlore.dev>
References: <582357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582357/commits/1816613514bb366cf28a7f1505c9c7751ba97e34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postfix-tlspol/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/postfix-tlspol/package.nix b/pkgs/by-name/po/postfix-tlspol/package.nix
index 6e0f9b4fd620..34a8a33598e9 100644
--- a/pkgs/by-name/po/postfix-tlspol/package.nix
+++ b/pkgs/by-name/po/postfix-tlspol/package.nix
@@ -7,13 +7,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "postfix-tlspol";
-  version = "1.14.4";
+  version = "1.14.5";
 
   src = fetchFromGitHub {
     owner = "Zuplu";
     repo = "postfix-tlspol";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+z5dkhM/UTKadY81dozVkPTcE6gzrN+ygXNWnag5ANw=";
+    hash = "sha256-PmtiEctP1fJJOJ0g+Kb3NNBS/oQp05uVvEPT2IsBxSQ=";
   };
 
   vendorHash = null;
