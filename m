From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imewlconverter: 3.2.0 -> 3.3.0
Date: Thu, 13 Nov 2025 12:40:35 +0000
Message-ID: <461226.patch.fa5f5225d713@nixpkgs.nixlore.dev>
In-Reply-To: <461226@nixpkgs.nixlore.dev>
References: <461226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461226/commits/fa5f5225d713d86d019d842de87709f6a76eb9fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imewlconverter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/im/imewlconverter/package.nix b/pkgs/by-name/im/imewlconverter/package.nix
index d652ff4131d3..03fc7704f69e 100644
--- a/pkgs/by-name/im/imewlconverter/package.nix
+++ b/pkgs/by-name/im/imewlconverter/package.nix
@@ -7,12 +7,12 @@
 
 buildDotnetModule {
   pname = "imewlconverter";
-  version = "3.2.0";
+  version = "3.3.0";
   src = fetchFromGitHub {
     owner = "studyzy";
     repo = "imewlconverter";
-    rev = "v3.2.0";
-    hash = "sha256-7rKWbLbRCnMmJ9pwqMYZZZujyxbX84g4rFQ/Ms/R+uE=";
+    rev = "v3.3.0";
+    hash = "sha256-4O25M91zOGK8nTxT0s7QlIcYYV0erWBErNlc2+BMpGk=";
   };
 
   projectFile = "src/ImeWlConverterCmd/ImeWlConverterCmd.csproj";
