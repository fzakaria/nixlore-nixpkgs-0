From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yoshimi: 2.3.4.1 -> 2.3.5.1
Date: Fri, 03 Oct 2025 03:13:08 +0000
Message-ID: <448131.patch.69535dae76b7@nixpkgs.nixlore.dev>
In-Reply-To: <448131@nixpkgs.nixlore.dev>
References: <448131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448131/commits/69535dae76b71c5821f844d63b03a038285b6e7a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yoshimi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yo/yoshimi/package.nix b/pkgs/by-name/yo/yoshimi/package.nix
index f7cf1f740c8a..f27f33c179a6 100644
--- a/pkgs/by-name/yo/yoshimi/package.nix
+++ b/pkgs/by-name/yo/yoshimi/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation rec {
   pname = "yoshimi";
-  version = "2.3.4.1";
+  version = "2.3.5.1";
 
   src = fetchFromGitHub {
     owner = "Yoshimi";
     repo = "yoshimi";
     rev = version;
-    hash = "sha256-d0NA4/uCC1jhksM7KOi+SXqeLiq9XZimXV0KUyRhWGs=";
+    hash = "sha256-A6laO4JhYFjuqBYmaQzZduHbDwdC+8zAVPqifbpJ8JQ=";
   };
 
   sourceRoot = "${src.name}/src";
