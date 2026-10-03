From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orioledb: 1.10-beta18 -> 1.10-beta19
Date: Sat, 03 Oct 2026 11:18:57 +0000
Message-ID: <569760.patch.de3f23d65757@nixpkgs.nixlore.dev>
In-Reply-To: <569760@nixpkgs.nixlore.dev>
References: <569760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569760/commits/de3f23d65757bfd576e79063fb4e64306e4b0139
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://github.com/orioledb/orioledb/releases/tag/beta19

> Extension SQL version stays at 1.10.
---
 pkgs/by-name/or/orioledb/extension.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/or/orioledb/extension.nix b/pkgs/by-name/or/orioledb/extension.nix
index 40a6f5e989f4..fb07694e6dac 100644
--- a/pkgs/by-name/or/orioledb/extension.nix
+++ b/pkgs/by-name/or/orioledb/extension.nix
@@ -10,14 +10,14 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "orioledb";
-  # SQL extension version is 1.10, official version is beta18
-  version = "1.10-beta18";
+  # SQL extension version is 1.10, official version is beta19
+  version = "1.10-beta19";
 
   src = fetchFromGitHub {
     owner = "orioledb";
     repo = "orioledb";
-    tag = "beta18";
-    hash = "sha256-kmNfneISVhlD9Pmnl69pkiAX77MzpzyJQB/5wQ1wiZc=";
+    tag = "beta19";
+    hash = "sha256-nLb3UHf2X+BFf5pXvUKW4LsSEtzmGy97Qw8rEkgewso=";
   };
 
   buildInputs = postgresql.buildInputs ++ [
