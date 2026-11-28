From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ijhttp: 261.25134.95 -> 263.7307.353
Date: Sat, 28 Nov 2026 01:02:52 +0000
Message-ID: <594413.patch.b7f7b46064f9@nixpkgs.nixlore.dev>
In-Reply-To: <594413@nixpkgs.nixlore.dev>
References: <594413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594413/commits/b7f7b46064f9a96e49398e70287de270e600558e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ij/ijhttp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ij/ijhttp/package.nix b/pkgs/by-name/ij/ijhttp/package.nix
index a91020516d1f..93f1501b6ff8 100644
--- a/pkgs/by-name/ij/ijhttp/package.nix
+++ b/pkgs/by-name/ij/ijhttp/package.nix
@@ -9,11 +9,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "ijhttp";
-  version = "261.25134.95";
+  version = "263.7307.353";
 
   src = fetchurl {
     url = "https://download.jetbrains.com/resources/intellij/http-client/${finalAttrs.version}/intellij-http-client.zip";
-    hash = "sha256-RlbpweLHmPvn/Xjtj8EkvAceu0bgJ3DhmKViaJ2jLJ0=";
+    hash = "sha256-cZTAQJzRt0jqq6qkbxHc7w82bQP7kXX+hVaoapH9IqQ=";
   };
 
   nativeBuildInputs = [
