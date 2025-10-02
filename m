From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-genai: 1.38.0 -> 1.47.0
Date: Thu, 02 Oct 2025 15:48:04 +0000
Message-ID: <448020.patch.8af15d1c3be5@nixpkgs.nixlore.dev>
In-Reply-To: <448020@nixpkgs.nixlore.dev>
References: <448020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448020/commits/8af15d1c3be517e7111b3b9240e07f2337914e1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/google-genai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-genai/default.nix b/pkgs/development/python-modules/google-genai/default.nix
index 39a9ee131d4a..878e4b9d469c 100644
--- a/pkgs/development/python-modules/google-genai/default.nix
+++ b/pkgs/development/python-modules/google-genai/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "google-genai";
-  version = "1.38.0";
+  version = "1.47.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "python-genai";
     tag = "v${version}";
-    hash = "sha256-gJaLEpNKHl6n1MvQDIUW7ynsHYH2eEPGsYso5jSysNg=";
+    hash = "sha256-Lt0wV9OB81BCJJkO2Hywo/MJ4NF2Bk6sOaD3tjgwK9g=";
   };
 
   build-system = [
