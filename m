From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sftool: 0.2.5 -> 0.2.7
Date: Sat, 21 Nov 2026 08:05:46 +0000
Message-ID: <591202.patch.a831454fb83a@nixpkgs.nixlore.dev>
In-Reply-To: <591202@nixpkgs.nixlore.dev>
References: <591202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591202/commits/a831454fb83a60c511bcb82fc3c43e8c19193af1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sf/sftool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sf/sftool/package.nix b/pkgs/by-name/sf/sftool/package.nix
index 47564f0af7aa..2993b92cda57 100644
--- a/pkgs/by-name/sf/sftool/package.nix
+++ b/pkgs/by-name/sf/sftool/package.nix
@@ -10,15 +10,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sftool";
-  version = "0.2.5";
+  version = "0.2.7";
   src = fetchFromGitHub {
     owner = "OpenSiFli";
     repo = "sftool";
     tag = finalAttrs.version;
-    hash = "sha256-ty95ZIFztbYOzdNfWNiDbPNbY3Jqyz2e2PZphPWE1mA=";
+    hash = "sha256-K1/Xtn0aUTY3qCfTNxrDBDDRH3jMcglPQd+WuhMMPos=";
   };
 
-  cargoHash = "sha256-0V+n6QhKfzQVy6emzNX6178PtYTaHVSWL5tW5BvqEpU=";
+  cargoHash = "sha256-IuUryGpAefbejJTRDzJSZDwUNy5qiJnOC5ajf7klm/c=";
 
   nativeBuildInputs = [
     pkg-config
