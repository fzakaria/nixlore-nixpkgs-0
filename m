From: "Simon Schoeters" <b2282e9d-46e8-4ec4-946a-b6ad84078b1c@astil.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pocket-libre: init at 1.3.0
Date: Sat, 07 Nov 2026 10:19:35 +0000
Message-ID: <584367.patch.aa69a15156ef@nixpkgs.nixlore.dev>
In-Reply-To: <584367@nixpkgs.nixlore.dev>
References: <584367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584367/commits/aa69a15156ef316c9e1ae125f8a94ec8046a6086
X-GitHub-Login: cimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pocket-libre/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/pocket-libre/package.nix b/pkgs/by-name/po/pocket-libre/package.nix
index b49f3cd3e76f..cd19f36f64ca 100644
--- a/pkgs/by-name/po/pocket-libre/package.nix
+++ b/pkgs/by-name/po/pocket-libre/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pocket-libre";
-  version = "1.2.0";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "shahcolate";
     repo = "pocket-libre";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j/172DS91CxX4wnRwnim8VyDRfONg7R/EtSXw2kvpFc=";
+    hash = "sha256-NrWR0Zd6b2IY+lBEmNsNcUtanf7mswwrXzQI31sw5Bc=";
   };
 
   build-system = with python3Packages; [
