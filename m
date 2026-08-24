From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jailer: 17.2.1 -> 17.3.4
Date: Mon, 24 Aug 2026 17:29:19 +0000
Message-ID: <556132.patch.e3ec1937ec2a@nixpkgs.nixlore.dev>
In-Reply-To: <556132@nixpkgs.nixlore.dev>
References: <556132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556132/commits/e3ec1937ec2a6bf989b3dd9cc692245539f3f493
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jailer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jailer/package.nix b/pkgs/by-name/ja/jailer/package.nix
index 1c10f1591f9b..ccac885bac3b 100644
--- a/pkgs/by-name/ja/jailer/package.nix
+++ b/pkgs/by-name/ja/jailer/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jailer";
-  version = "17.2.1";
+  version = "17.3.4";
 
   src = fetchFromGitHub {
     owner = "Wisser";
     repo = "Jailer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/9VXlvoUU0fMQAOucL3GtaPDSpw5cUSZ97MS3owFj6Y=";
+    hash = "sha256-fvx2u9xvj/8pwsKRgqdo5E1rfvsId5BGbC6OKdLrs00=";
   };
 
   nativeBuildInputs = [
