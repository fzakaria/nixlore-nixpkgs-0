From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] f2: 2.2.2 -> 2.2.3
Date: Tue, 08 Sep 2026 15:51:12 +0000
Message-ID: <561310.patch.f328bbd215ee@nixpkgs.nixlore.dev>
In-Reply-To: <561310@nixpkgs.nixlore.dev>
References: <561310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561310/commits/f328bbd215eea3d243db39d0247a61b7ebff3368
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/f2/f2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/f2/f2/package.nix b/pkgs/by-name/f2/f2/package.nix
index 5cadfa2b003e..0e6dc9997edd 100644
--- a/pkgs/by-name/f2/f2/package.nix
+++ b/pkgs/by-name/f2/f2/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "f2";
-  version = "2.2.2";
+  version = "2.2.3";
 
   src = fetchFromGitHub {
     owner = "ayoisaiah";
     repo = "f2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Kjq3QTK8FE/UDjy1OAHkzHKuK2EBNHtfDQnFAlyWbYw=";
+    hash = "sha256-+rHqNTJ8L9tanoQhDCjK2Niv4ZPwIlt348AdYyHZ798=";
   };
 
-  vendorHash = "sha256-tkDcC/2EdeNC60vbbRJ3zlsXvOYYkjr0QYO/aeEtQS0=";
+  vendorHash = "sha256-tH75OI9fTMEKqoTrWgl0d0Jv/M8NNCM7iJOS73we/hI=";
 
   ldflags = [
     "-s"
