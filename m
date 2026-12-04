From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lefthook: 2.2.3 -> 2.2.4
Date: Fri, 04 Dec 2026 10:38:37 +0000
Message-ID: <597454.patch.4faac9bbe91a@nixpkgs.nixlore.dev>
In-Reply-To: <597454@nixpkgs.nixlore.dev>
References: <597454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597454/commits/4faac9bbe91a6347d6725ef59c4cce8c2f003e59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lefthook/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/lefthook/package.nix b/pkgs/by-name/le/lefthook/package.nix
index d1e176ed1cf1..0b166a8acd88 100644
--- a/pkgs/by-name/le/lefthook/package.nix
+++ b/pkgs/by-name/le/lefthook/package.nix
@@ -8,13 +8,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "lefthook";
-  version = "2.2.3";
+  version = "2.2.4";
 
   src = fetchFromGitHub {
     owner = "evilmartians";
     repo = "lefthook";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-MrgCby1di9tX/AtPGSldLRE+24/+fnaW7+RpKWL/mTo=";
+    hash = "sha256-r/dtLo6m9dRyPoW89OY6NozxEBpDeYi12W/jeOAo25E=";
   };
 
   vendorHash = "sha256-lDcj2IxAN26+KFLyCinfqvdIr96X9OBU7UsRdf6mQ7w=";
