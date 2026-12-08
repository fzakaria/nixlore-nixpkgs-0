From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sstp: 1.0.20 -> 1.0.21
Date: Tue, 08 Dec 2026 21:41:51 +0000
Message-ID: <599583.patch.d73db53b55cf@nixpkgs.nixlore.dev>
In-Reply-To: <599583@nixpkgs.nixlore.dev>
References: <599583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599583/commits/d73db53b55cfce29f58a20891b8aafcc3c615534
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bb1fc3fabfa6cfa9b3bfd373a69e0977d93260e2)
---
 pkgs/by-name/ss/sstp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ss/sstp/package.nix b/pkgs/by-name/ss/sstp/package.nix
index 840cf89a1bc8..a073f7e2780b 100644
--- a/pkgs/by-name/ss/sstp/package.nix
+++ b/pkgs/by-name/ss/sstp/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sstp-client";
-  version = "1.0.20";
+  version = "1.0.21";
 
   src = fetchFromGitLab {
     owner = "sstp-project";
     repo = "sstp-client";
     tag = finalAttrs.version;
-    hash = "sha256-6rylWUmZrQbDPPLvOth7rR0v6hu64Ia1crZhO/GcAoY=";
+    hash = "sha256-v+MzsvXJb01lTaYxzWI+v6BVZI4Eh43zNCQ8c6yN5b8=";
   };
 
   postPatch = ''
