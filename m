From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gersemi: 0.29.1 -> 0.29.2
Date: Thu, 08 Oct 2026 03:22:30 +0000
Message-ID: <571598.patch.1efcd71eaf55@nixpkgs.nixlore.dev>
In-Reply-To: <571598@nixpkgs.nixlore.dev>
References: <571598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571598/commits/1efcd71eaf556e5ea76071cca039ba0a797f3114
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gersemi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gersemi/package.nix b/pkgs/by-name/ge/gersemi/package.nix
index d8717fbc03ac..546c6a028f35 100644
--- a/pkgs/by-name/ge/gersemi/package.nix
+++ b/pkgs/by-name/ge/gersemi/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gersemi";
-  version = "0.29.1";
+  version = "0.29.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BlankSpruce";
     repo = "gersemi";
     tag = finalAttrs.version;
-    hash = "sha256-SEIg8jIB5mP0qdlOP99pCGD8MYAiUfOi4p5jg2/ZHbk=";
+    hash = "sha256-PEx5cT6jn0v4fm5ABqBvUKaJH9YS8kfZWdg5rUHSrUw=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
