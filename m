From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sstp: 1.0.20 -> 1.0.21
Date: Sun, 06 Dec 2026 01:04:49 +0000
Message-ID: <598154.patch.bb1fc3fabfa6@nixpkgs.nixlore.dev>
In-Reply-To: <598154@nixpkgs.nixlore.dev>
References: <598154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598154/commits/bb1fc3fabfa6cfa9b3bfd373a69e0977d93260e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
