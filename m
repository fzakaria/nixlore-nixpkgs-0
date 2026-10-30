From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ddgs: 9.16.0 -> 9.16.1
Date: Fri, 30 Oct 2026 08:45:18 +0000
Message-ID: <580869.patch.e7850ed868a1@nixpkgs.nixlore.dev>
In-Reply-To: <580869@nixpkgs.nixlore.dev>
References: <580869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580869/commits/e7850ed868a170390de4ec3a6b4274fe50c30168
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ddgs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ddgs/default.nix b/pkgs/development/python-modules/ddgs/default.nix
index 7c4bf2c96042..db73b718252c 100644
--- a/pkgs/development/python-modules/ddgs/default.nix
+++ b/pkgs/development/python-modules/ddgs/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ddgs";
-  version = "9.16.0";
+  version = "9.16.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "deedy5";
     repo = "ddgs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-r65Ak4J6W47sQrDfo1KVcBjgavXjvcprggrA0BoEMA0=";
+    hash = "sha256-R2kk6tGzHJjxeh/6TfeID11ChwABQo+Kjhv/itKsfD4=";
   };
 
   build-system = [ setuptools ];
