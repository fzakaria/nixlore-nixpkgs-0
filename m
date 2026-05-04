From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openrefine: stop using jdk17
Date: Mon, 04 May 2026 10:54:59 +0000
Message-ID: <516451.patch.b647047d58f6@nixpkgs.nixlore.dev>
In-Reply-To: <516451@nixpkgs.nixlore.dev>
References: <516451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516451/commits/b647047d58f62a2b0eba4e64a61468406c70d436
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrefine/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openrefine/package.nix b/pkgs/by-name/op/openrefine/package.nix
index ade8dfc0936c..cb29771172c1 100644
--- a/pkgs/by-name/op/openrefine/package.nix
+++ b/pkgs/by-name/op/openrefine/package.nix
@@ -4,14 +4,13 @@
   fetchFromGitHub,
   buildNpmPackage,
   curl,
-  jdk17,
+  jdk,
   jq,
   makeWrapper,
   maven,
 }:
 
 let
-  jdk = jdk17;
   version = "3.10.1";
   src = fetchFromGitHub {
     owner = "openrefine";
