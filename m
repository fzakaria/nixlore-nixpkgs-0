From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exfatprogs: 1.4.3 -> 1.4.4
Date: Tue, 10 Nov 2026 13:02:15 +0000
Message-ID: <586082.patch.66136fc3f76e@nixpkgs.nixlore.dev>
In-Reply-To: <586082@nixpkgs.nixlore.dev>
References: <586082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586082/commits/66136fc3f76e54f829da5d58f0763d6fea5f4a86
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exfatprogs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exfatprogs/package.nix b/pkgs/by-name/ex/exfatprogs/package.nix
index fb9035a756ba..0f8696151b92 100644
--- a/pkgs/by-name/ex/exfatprogs/package.nix
+++ b/pkgs/by-name/ex/exfatprogs/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "exfatprogs";
-  version = "1.4.3";
+  version = "1.4.4";
 
   src = fetchFromGitHub {
     owner = "exfatprogs";
     repo = "exfatprogs";
     tag = finalAttrs.version;
-    hash = "sha256-twzHX8Uee0Uf8w1OsXWjecOl+Qs51jdJXK1sqdt6+4k=";
+    hash = "sha256-HehCL80K3D8hUOk+l2SAEbh3NzVChD1eA1vXxQcO3q0=";
   };
 
   nativeBuildInputs = [
