From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fooyin: 0.15.0 -> 0.15.1
Date: Wed, 18 Nov 2026 09:09:31 +0000
Message-ID: <589830.patch.264a9004c922@nixpkgs.nixlore.dev>
In-Reply-To: <589830@nixpkgs.nixlore.dev>
References: <589830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589830/commits/264a9004c92202c593289bbecf3d9f1eb28c74d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fooyin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/fooyin/package.nix b/pkgs/by-name/fo/fooyin/package.nix
index 526dbe172e78..8940c594497c 100644
--- a/pkgs/by-name/fo/fooyin/package.nix
+++ b/pkgs/by-name/fo/fooyin/package.nix
@@ -40,13 +40,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fooyin";
-  version = "0.15.0";
+  version = "0.15.1";
 
   src = fetchFromGitHub {
     owner = "fooyin";
     repo = "fooyin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WOL3ZjJAN4JUthHN3rUj1GXr0jazz+4zeeIGOc3wzLA=";
+    hash = "sha256-ttMJyY5+h+z0BxrK5bajgMoFdKrJSmChI4u0m/AeulI=";
   };
 
   __structuredAttrs = true;
