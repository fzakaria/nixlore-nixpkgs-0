From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antimony: 2022-11-23 -> 0.9.3-unstable-2025-10-12
Date: Mon, 03 Nov 2025 18:50:11 +0000
Message-ID: <458194.patch.1baa12bcdad1@nixpkgs.nixlore.dev>
In-Reply-To: <458194@nixpkgs.nixlore.dev>
References: <458194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458194/commits/1baa12bcdad1b67373271f7d955d720314a98ba8
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antimony/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/antimony/package.nix b/pkgs/by-name/an/antimony/package.nix
index 05c29ae9e698..2e9a10ff08d8 100644
--- a/pkgs/by-name/an/antimony/package.nix
+++ b/pkgs/by-name/an/antimony/package.nix
@@ -16,19 +16,19 @@
 }:
 
 let
-  gitRev = "8b805c674adad536f9dd552b4be75fadcb3c7db6";
+  gitRev = "b4b000937376a0ecf7ca1a2e708fb243624e7bdd";
   gitBranch = "develop";
   gitTag = "0.9.3";
 in
 stdenv.mkDerivation {
   pname = "antimony";
-  version = "2022-11-23";
+  version = "0.9.3-unstable-2025-10-12";
 
   src = fetchFromGitHub {
     owner = "mkeeter";
     repo = "antimony";
     rev = gitRev;
-    sha256 = "NmOuBewfHqtAim2cNP62LXgRjVWuVUGweV46sY1qjGk=";
+    hash = "sha256-O+nzL9XMCbtQiJx4xRs9w8a7uVqroZgxGnY0cydeqmw=";
   };
 
   patches = [ ./paths-fix.patch ];
