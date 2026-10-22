From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cagebreak: 3.2.0 -> 3.2.1
Date: Thu, 22 Oct 2026 10:24:31 +0000
Message-ID: <577273.patch.b063844ed566@nixpkgs.nixlore.dev>
In-Reply-To: <577273@nixpkgs.nixlore.dev>
References: <577273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577273/commits/b063844ed566fc9ccc5f7dd7ece3308df364e330
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cagebreak/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cagebreak/package.nix b/pkgs/by-name/ca/cagebreak/package.nix
index ebf1790c89d6..505422cfca32 100644
--- a/pkgs/by-name/ca/cagebreak/package.nix
+++ b/pkgs/by-name/ca/cagebreak/package.nix
@@ -29,13 +29,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cagebreak";
-  version = "3.2.0";
+  version = "3.2.1";
 
   src = fetchFromGitHub {
     owner = "project-repo";
     repo = "cagebreak";
     tag = finalAttrs.version;
-    hash = "sha256-N8FNVZXugRKS+yeU53oAYxE7mm83PCIOLivOHnuB5tI=";
+    hash = "sha256-MnavSWvYuiyQP+sIFnlU4647oemqe0bTiJF5W0vRq/U=";
   };
 
   nativeBuildInputs = [
