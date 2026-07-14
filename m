From: "uiop" <uiop@wasdhjkl.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixd: 2.9.1 -> 2.9.2
Date: Tue, 14 Jul 2026 20:07:22 +0000
Message-ID: <541926.patch.1df0faa0ca85@nixpkgs.nixlore.dev>
In-Reply-To: <541926@nixpkgs.nixlore.dev>
References: <541926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541926/commits/1df0faa0ca8563ea7c635725065c6dc4ea34f944
X-GitHub-Login: wasdhjklxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/nix-community/nixd/releases/tag/2.9.2
---
 pkgs/development/tools/language-servers/nixd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
index e1c25f8f2dc1..0a27b665855c 100644
--- a/pkgs/development/tools/language-servers/nixd/default.nix
+++ b/pkgs/development/tools/language-servers/nixd/default.nix
@@ -23,13 +23,13 @@
 let
   nixComponents = nixVersions.nixComponents_2_34;
   common = rec {
-    version = "2.9.1";
+    version = "2.9.2";
 
     src = fetchFromGitHub {
       owner = "nix-community";
       repo = "nixd";
       tag = version;
-      hash = "sha256-S/E16Yf3Qh098qXxl0pimSy/5gkkd1n/Os6B9REWleg=";
+      hash = "sha256-rjLF0nTRuPKVyxXjNlkHG6k4SdcSwjNOW26u/qlP8uA=";
     };
 
     nativeBuildInputs = [
