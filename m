From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] stalwart_1_0.spam-filter: 3.0.3 -> 3.0.4
Date: Mon, 02 Nov 2026 18:41:46 +0000
Message-ID: <582349.patch.0f6cfbbb9787@nixpkgs.nixlore.dev>
In-Reply-To: <582349@nixpkgs.nixlore.dev>
References: <582349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582349/commits/0f6cfbbb9787797a874c9991e1400437c27fd493
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: https://github.com/stalwartlabs/spam-filter/compare/v3.0.3...v3.0.4
* changelog: https://github.com/stalwartlabs/spam-filter/releases/tag/v3.0.4
---
 pkgs/by-name/st/stalwart_1_0/spam-filter.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stalwart_1_0/spam-filter.nix b/pkgs/by-name/st/stalwart_1_0/spam-filter.nix
index 0da84172239c..41da0fb611d5 100644
--- a/pkgs/by-name/st/stalwart_1_0/spam-filter.nix
+++ b/pkgs/by-name/st/stalwart_1_0/spam-filter.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "spam-filter";
-  version = "3.0.3";
+  version = "3.0.4";
 
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "spam-filter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-guNyl8SpdCT2gM+kA0vqN/JIUCqD7T1yPtbzUh6n37w=";
+    hash = "sha256-nfhbbUrhuEWFfMm/MwSW4jc1GZ5fdJQxK6S8lLTnrpE=";
   };
 
   __structuredAttrs = true;
