From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dippi: 5.0.3 -> 5.0.4
Date: Wed, 21 Oct 2026 10:40:52 +0000
Message-ID: <576774.patch.f6db5bee88f2@nixpkgs.nixlore.dev>
In-Reply-To: <576774@nixpkgs.nixlore.dev>
References: <576774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576774/commits/f6db5bee88f24a8cb78942b0a22c70951a4a99c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dippi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/dippi/package.nix b/pkgs/by-name/di/dippi/package.nix
index 7269c1add45e..220d1884233b 100644
--- a/pkgs/by-name/di/dippi/package.nix
+++ b/pkgs/by-name/di/dippi/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dippi";
-  version = "5.0.3";
+  version = "5.0.4";
 
   src = fetchFromGitHub {
     owner = "cassidyjames";
     repo = "dippi";
     rev = finalAttrs.version;
-    hash = "sha256-8xtSTOMIBKi9vkBSjux9jh0ugmo+7UvTZYl1RpBgRDc=";
+    hash = "sha256-gvBPJGbbx6KVOyqQ/FtaSC0tzWo9xft+ASLX81F2jLo=";
   };
 
   nativeBuildInputs = [
