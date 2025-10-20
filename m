From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basicswap: 0.14.4 -> 0.15.1
Date: Mon, 20 Oct 2025 21:26:22 +0000
Message-ID: <454001.patch.d7d48a54dfc2@nixpkgs.nixlore.dev>
In-Reply-To: <454001@nixpkgs.nixlore.dev>
References: <454001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454001/commits/d7d48a54dfc242cbe95850af4c7e4fad572fd1af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/basicswap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/basicswap/package.nix b/pkgs/by-name/ba/basicswap/package.nix
index b075824140ad..f0280bf834cf 100644
--- a/pkgs/by-name/ba/basicswap/package.nix
+++ b/pkgs/by-name/ba/basicswap/package.nix
@@ -58,14 +58,14 @@ let
 in
 python3Packages.buildPythonApplication rec {
   pname = "basicswap";
-  version = "0.14.4";
+  version = "0.15.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "basicswap";
     repo = "basicswap";
     tag = "v${version}";
-    hash = "sha256-UhuBTbGULImqRSsbg0QNb3yvnN7rnSzycweDLbqrW+8=";
+    hash = "sha256-KE8NxNDzVWDuqljB97/27UOC2NQoNYGL4XnxqT43fDY=";
   };
 
   postPatch = ''
