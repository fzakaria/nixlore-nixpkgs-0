From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ziggity: 0.66.0 -> 0.70.0
Date: Mon, 30 Nov 2026 17:49:31 +0000
Message-ID: <595684.patch.c0b6092f4a1f@nixpkgs.nixlore.dev>
In-Reply-To: <595684@nixpkgs.nixlore.dev>
References: <595684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595684/commits/c0b6092f4a1fa8c100dbbfb08bacb67f4405fdac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/ziggity/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zi/ziggity/package.nix b/pkgs/by-name/zi/ziggity/package.nix
index 22852dbbeeb1..cee43eebe9b3 100644
--- a/pkgs/by-name/zi/ziggity/package.nix
+++ b/pkgs/by-name/zi/ziggity/package.nix
@@ -17,13 +17,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ziggity";
-  version = "0.66.0";
+  version = "0.70.0";
 
   src = fetchFromGitHub {
     owner = "simoarpe";
     repo = "ziggity";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QAW2cXr2pBLDD08rPye2ALWk0VvXoped3c0OtDb02W4=";
+    hash = "sha256-Jiz9VfY/Zaa8P4vuK525AQNkh2rxmkNuN19ISEVfaWM=";
   };
 
   zigDeps = zig.fetchDeps {
