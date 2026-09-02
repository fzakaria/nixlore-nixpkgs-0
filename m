From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zennotes-desktop: 2.43.0 -> 2.44.0
Date: Wed, 02 Sep 2026 19:04:46 +0000
Message-ID: <559246.patch.d9547c8f1094@nixpkgs.nixlore.dev>
In-Reply-To: <559246@nixpkgs.nixlore.dev>
References: <559246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559246/commits/d9547c8f109442efc674c421381732e21738ec70
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zennotes-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zennotes-desktop/package.nix b/pkgs/by-name/ze/zennotes-desktop/package.nix
index 4766d5841ef2..df7ecbcc29d3 100644
--- a/pkgs/by-name/ze/zennotes-desktop/package.nix
+++ b/pkgs/by-name/ze/zennotes-desktop/package.nix
@@ -13,14 +13,14 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "zennotes-desktop";
-  version = "2.43.0";
-  npmDepsHash = "sha256-SsxRUc8DBRaa0reoVso329hFCidXS/5wPjX3GwBXgQs=";
+  version = "2.44.0";
+  npmDepsHash = "sha256-uqMOTlBVflLMNiD5KWaoXMEDrnPQvjPTKAHZkhO1daU=";
 
   src = fetchFromGitHub {
     owner = "ZenNotes";
     repo = "zennotes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PPJ94IvHIKBjmEsqHWqhBkMxeuG9FmeSjcUSA/Dw3nQ=";
+    hash = "sha256-ZHa/LqAqSoQ3Kp7RhyWZXeiiMi6YK6qPRsQeNjDJo84=";
   };
 
   npmWorkspace = "apps/desktop";
