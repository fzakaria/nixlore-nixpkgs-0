From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langsmith: 0.7.22 -> 0.7.25
Date: Sat, 04 Apr 2026 09:02:47 +0000
Message-ID: <506544.patch.78932a8d4d87@nixpkgs.nixlore.dev>
In-Reply-To: <506544@nixpkgs.nixlore.dev>
References: <506544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506544/commits/78932a8d4d87547721f0d32f12636344d410f3c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langsmith/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langsmith/default.nix b/pkgs/development/python-modules/langsmith/default.nix
index ea327290d0ec..6ce89991b00e 100644
--- a/pkgs/development/python-modules/langsmith/default.nix
+++ b/pkgs/development/python-modules/langsmith/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langsmith";
-  version = "0.7.22";
+  version = "0.7.25";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langsmith-sdk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-raotchNZFcQPUvQckq4Z6ntvh4tviCjTLv2s5Ueulqw=";
+    hash = "sha256-ovIY2JIygUqqYOsYb1J+YfpgS5dTtFIAlK2KOEwwpeI=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python";
