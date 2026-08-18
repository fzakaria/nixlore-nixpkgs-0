From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hekatomb: relax chardet
Date: Tue, 18 Aug 2026 22:34:50 +0000
Message-ID: <554096.patch.1ac1ae79929a@nixpkgs.nixlore.dev>
In-Reply-To: <554096@nixpkgs.nixlore.dev>
References: <554096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554096/commits/1ac1ae79929ae5710189d68668e22a8e789298ed
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hekatomb/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/hekatomb/package.nix b/pkgs/by-name/he/hekatomb/package.nix
index d11322875615..5853390ebb00 100644
--- a/pkgs/by-name/he/hekatomb/package.nix
+++ b/pkgs/by-name/he/hekatomb/package.nix
@@ -17,12 +17,11 @@ python3.pkgs.buildPythonApplication {
   };
 
   pythonRelaxDeps = [
+    "chardet"
     "impacket"
   ];
 
-  nativeBuildInputs = with python3.pkgs; [
-    poetry-core
-  ];
+  nativeBuildInputs = with python3.pkgs; [ poetry-core ];
 
   propagatedBuildInputs = with python3.pkgs; [
     chardet
