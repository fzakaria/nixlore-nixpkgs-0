From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tkmm: 2.2.2 -> 2.2.4
Date: Tue, 08 Dec 2026 10:35:26 +0000
Message-ID: <599158.patch.a875e18d4a31@nixpkgs.nixlore.dev>
In-Reply-To: <599158@nixpkgs.nixlore.dev>
References: <599158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599158/commits/a875e18d4a310010afe5ec94d3934fa5f57d0311
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tk/tkmm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tk/tkmm/package.nix b/pkgs/by-name/tk/tkmm/package.nix
index 0c09d65c5b07..c4382443b711 100644
--- a/pkgs/by-name/tk/tkmm/package.nix
+++ b/pkgs/by-name/tk/tkmm/package.nix
@@ -13,13 +13,13 @@
 }:
 buildDotnetModule (finalAttrs: {
   pname = "tkmm";
-  version = "2.2.2";
+  version = "2.2.4";
 
   src = fetchFromGitHub {
     owner = "TKMM-Team";
     repo = "Tkmm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Z9BfqSEa3smB70EKWw4Wsv8VlxFfr5BXd1UIHes4Uzk=";
+    hash = "sha256-VgME4iRPtSdETYoQWFd2NI3JWVjjxpyxDhP2L8OSRok=";
     fetchSubmodules = true;
   };
 
