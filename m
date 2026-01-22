From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trackma: 0.9 -> 0.10.2
Date: Thu, 22 Jan 2026 12:01:23 +0000
Message-ID: <482656.patch.ae5f7114954b@nixpkgs.nixlore.dev>
In-Reply-To: <482656@nixpkgs.nixlore.dev>
References: <482656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482656/commits/ae5f7114954ba2c5283c85f50d42fecd9618f9a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trackma/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/trackma/package.nix b/pkgs/by-name/tr/trackma/package.nix
index e1f204efd7d7..d67c77ae7f7a 100644
--- a/pkgs/by-name/tr/trackma/package.nix
+++ b/pkgs/by-name/tr/trackma/package.nix
@@ -32,14 +32,14 @@ let
 in
 python3.pkgs.buildPythonApplication rec {
   pname = "trackma";
-  version = "0.9";
+  version = "0.10.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "z411";
     repo = "trackma";
     tag = "v${version}";
-    sha256 = "Hov9qdVabu1k3SIoUmvcRtSK8TcETqGPXI2RqN/bei4=";
+    sha256 = "urhqQ/PAeQXg/S/Muit8REVS7LWOEHp2mrzAmcZWIO4=";
     fetchSubmodules = true; # for anime-relations submodule
   };
 
