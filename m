From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] await: 1.0.7 -> 2.1.0
Date: Sat, 30 Aug 2025 10:44:49 +0000
Message-ID: <438577.patch.d03f69f9755a@nixpkgs.nixlore.dev>
In-Reply-To: <438577@nixpkgs.nixlore.dev>
References: <438577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438577/commits/d03f69f9755a2dc484c8626ee7e115031e215c44
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/await/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/await/package.nix b/pkgs/by-name/aw/await/package.nix
index f0366d440154..006cb27558a5 100644
--- a/pkgs/by-name/aw/await/package.nix
+++ b/pkgs/by-name/aw/await/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "await";
-  version = "1.0.7";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "slavaGanzin";
     repo = "await";
     rev = version;
-    hash = "sha256-Yrit1WdWIfjwqbjvyjrPT3EqSSkooYX+uoOstbxy//I=";
+    hash = "sha256-p0rB1fPfBL1Vj4p7IZtmLhfB5LwwyRaiCVSeDZAXJAo=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
