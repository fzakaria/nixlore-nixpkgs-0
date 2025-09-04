From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] _64gram: 1.1.77 -> 1.1.78
Date: Thu, 04 Sep 2025 18:42:04 +0000
Message-ID: <440225.patch.d7ec0e5f4a07@nixpkgs.nixlore.dev>
In-Reply-To: <440225@nixpkgs.nixlore.dev>
References: <440225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440225/commits/d7ec0e5f4a073f1c0c56f4922a26a6981da4f525
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_6/_64gram/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/_6/_64gram/package.nix b/pkgs/by-name/_6/_64gram/package.nix
index ea21b2742187..a7c00a1cacb1 100644
--- a/pkgs/by-name/_6/_64gram/package.nix
+++ b/pkgs/by-name/_6/_64gram/package.nix
@@ -15,13 +15,13 @@ telegram-desktop.override {
   inherit withWebkit;
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (old: rec {
     pname = "64gram-unwrapped";
-    version = "1.1.77";
+    version = "1.1.78";
 
     src = fetchFromGitHub {
       owner = "TDesktop-x64";
       repo = "tdesktop";
       tag = "v${version}";
-      hash = "sha256-qpL/OCcFi9WRfFhfDLbaHzybTBG5WmcV1I+jsFJISYM=";
+      hash = "sha256-3iMDkosa19iVd3b1dS+xONZZokFnvjuehHFN05NsCTY=";
       fetchSubmodules = true;
     };
 
