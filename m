From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stalwart_1.webui: 2.1.3 -> 2.2.0
Date: Mon, 07 Dec 2026 17:21:40 +0000
Message-ID: <598834.patch.340739dc7e30@nixpkgs.nixlore.dev>
In-Reply-To: <598834@nixpkgs.nixlore.dev>
References: <598834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598834/commits/340739dc7e30b35d1aa8254f93bd1969ce052b25
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: https://github.com/stalwartlabs/webui/compare/v2.1.3...v2.2.0
* changelog: https://github.com/stalwartlabs/webui/releases/tag/v2.2.0
---
 pkgs/by-name/st/stalwart_1/webui.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stalwart_1/webui.nix b/pkgs/by-name/st/stalwart_1/webui.nix
index 8339dfefbc3a..e8bfc3a8472b 100644
--- a/pkgs/by-name/st/stalwart_1/webui.nix
+++ b/pkgs/by-name/st/stalwart_1/webui.nix
@@ -8,13 +8,13 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "webui";
-  version = "2.1.3";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "webui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+G+wpbdR9knmJAiK/fM0cgyW+hln7Zw7TZfVnugmfJ0=";
+    hash = "sha256-UfEFU37BGCzpN8nnGrMebjHPmKIFsiYbZXhzErqb6lE=";
   };
 
   npmDepsHash = "sha256-GRWQDcd/5t5oUasnDTaEQ7KMSKZVfcS9mRa4EDc0uAY=";
