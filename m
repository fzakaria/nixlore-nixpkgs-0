From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adjustor: 3.11.8 -> 4.0.1
Date: Sat, 06 Dec 2025 13:16:05 +0000
Message-ID: <468413.patch.a750ecd03d37@nixpkgs.nixlore.dev>
In-Reply-To: <468413@nixpkgs.nixlore.dev>
References: <468413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468413/commits/a750ecd03d37384c50a2fb5d333be77e6442f051
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adjustor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adjustor/package.nix b/pkgs/by-name/ad/adjustor/package.nix
index 74bb9d0916f4..064c51901577 100644
--- a/pkgs/by-name/ad/adjustor/package.nix
+++ b/pkgs/by-name/ad/adjustor/package.nix
@@ -8,14 +8,14 @@
 }:
 python3Packages.buildPythonPackage rec {
   pname = "adjustor";
-  version = "3.11.8";
+  version = "4.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hhd-dev";
     repo = "adjustor";
     tag = "v${version}";
-    hash = "sha256-BS0zV8nan61fTUs3v6nmGBuqPEDjATxBG792ZrrreAI=";
+    hash = "sha256-soHfIwLEJzZxfGAclx61gwsru1JUAMp32djmKTRWH30=";
   };
 
   # This package relies on several programs expected to be on the user's PATH.
