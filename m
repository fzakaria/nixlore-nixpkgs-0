From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnxml: 0.18.5 -> 0.18.6
Date: Fri, 30 Oct 2026 12:40:35 +0000
Message-ID: <580963.patch.b56747394dde@nixpkgs.nixlore.dev>
In-Reply-To: <580963@nixpkgs.nixlore.dev>
References: <580963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580963/commits/b56747394ddea41f3f627005c60c3bd989a3d71b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnxml/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libnxml/package.nix b/pkgs/by-name/li/libnxml/package.nix
index abfa3959d5cb..1983e4e74946 100644
--- a/pkgs/by-name/li/libnxml/package.nix
+++ b/pkgs/by-name/li/libnxml/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libnxml";
-  version = "0.18.5";
+  version = "0.18.6";
 
   src = fetchFromGitHub {
     owner = "bakulf";
     repo = "libnxml";
     tag = finalAttrs.version;
-    hash = "sha256-6KI1bsfDgGJ4x8Wv7fcwCKm5AILa3jLnV53JY1g9B+M=";
+    hash = "sha256-PbTTnCS4QnBBVmdri3cIxYl0CVdXM7hImA14P6r5a1k=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
