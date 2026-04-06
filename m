From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnucap: 20240220 -> 20260729
Date: Mon, 06 Apr 2026 12:38:51 +0000
Message-ID: <507259.patch.a1f6dde49128@nixpkgs.nixlore.dev>
In-Reply-To: <507259@nixpkgs.nixlore.dev>
References: <507259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507259/commits/a1f6dde491283f20cef542843912ea9454a86ba4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnucap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnucap/package.nix b/pkgs/by-name/gn/gnucap/package.nix
index 056aac1fb914..c2f194c87063 100644
--- a/pkgs/by-name/gn/gnucap/package.nix
+++ b/pkgs/by-name/gn/gnucap/package.nix
@@ -12,12 +12,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnucap";
-  version = "20240220";
+  version = "20260729";
 
   src = fetchgit {
     url = "https://https.git.savannah.gnu.org/git/gnucap.git";
     tag = finalAttrs.version;
-    hash = "sha256-aZMiNKwI6eQZAxlF/+GoJhKczohgGwZ0/Wgpv3+AhYY=";
+    hash = "sha256-l9FA/7Kl8MgbrbWMQPplo5ohvKcNeriJEgLzZrUTEw8=";
   };
 
   nativeBuildInputs = [
