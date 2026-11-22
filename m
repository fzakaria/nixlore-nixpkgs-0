From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simdutf: 9.3.3 -> 9.4.0
Date: Sun, 22 Nov 2026 02:51:25 +0000
Message-ID: <591566.patch.12e496157a83@nixpkgs.nixlore.dev>
In-Reply-To: <591566@nixpkgs.nixlore.dev>
References: <591566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591566/commits/12e496157a8394876d81ef9d744936ae0f3f5760
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simdutf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simdutf/package.nix b/pkgs/by-name/si/simdutf/package.nix
index 37b181636375..5cf5139925db 100644
--- a/pkgs/by-name/si/simdutf/package.nix
+++ b/pkgs/by-name/si/simdutf/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "simdutf";
-  version = "9.3.3";
+  version = "9.4.0";
 
   src = fetchFromGitHub {
     owner = "simdutf";
     repo = "simdutf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xCQf+PQKybvGIN/DxwNIrSpkQFdCCyo/A7pXThsd6zk=";
+    hash = "sha256-ibyNdzQsa9S0S6acjdWdKS228jxHyUAKE+k8nzZ7HBc=";
   };
 
   outputs = [
