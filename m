From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caffeine-ng: 4.3.2 -> 4.3.0
Date: Fri, 19 Jun 2026 09:02:33 +0000
Message-ID: <533231.patch.5ad847adc7d5@nixpkgs.nixlore.dev>
In-Reply-To: <533231@nixpkgs.nixlore.dev>
References: <533231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533231/commits/5ad847adc7d5df27036f44a139f388b863368cd4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caffeine-ng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/caffeine-ng/package.nix b/pkgs/by-name/ca/caffeine-ng/package.nix
index 481aa8870161..a3e23e3689b6 100644
--- a/pkgs/by-name/ca/caffeine-ng/package.nix
+++ b/pkgs/by-name/ca/caffeine-ng/package.nix
@@ -19,14 +19,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "caffeine-ng";
-  version = "4.3.2";
+  version = "4.3.0";
   pyproject = false;
 
   src = fetchFromCodeberg {
     owner = "WhyNotHugo";
     repo = "caffeine-ng";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-eJ/0lzE5X1WFhgTAgI/SOmtxPbK7ppTk90RWobPZk2o=";
+    hash = "sha256-q9UkM4LPL4hv5NteaMJaU8fwExxiFZx5+4kBW/Bwc5k=";
   };
 
   nativeBuildInputs = [
