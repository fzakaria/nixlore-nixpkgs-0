From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.json-stream-rs-tokenizer: 0.5.1 -> 0.5.5
Date: Fri, 02 Jan 2026 22:53:02 +0000
Message-ID: <476405.patch.7f70c8d00536@nixpkgs.nixlore.dev>
In-Reply-To: <476405@nixpkgs.nixlore.dev>
References: <476405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476405/commits/7f70c8d00536295229c7a826d3ee575f2083f814
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/json-stream-rs-tokenizer/default.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/json-stream-rs-tokenizer/default.nix b/pkgs/development/python-modules/json-stream-rs-tokenizer/default.nix
index 9b0f39700075..948f0dee1523 100644
--- a/pkgs/development/python-modules/json-stream-rs-tokenizer/default.nix
+++ b/pkgs/development/python-modules/json-stream-rs-tokenizer/default.nix
@@ -16,19 +16,19 @@
 
 buildPythonPackage rec {
   pname = "json-stream-rs-tokenizer";
-  version = "0.5.1";
+  version = "0.5.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "smheidrich";
     repo = "py-json-stream-rs-tokenizer";
     tag = "v${version}";
-    hash = "sha256-D18nMRyCDr2NGBkdo7Lq8gaaMiOXwZAob4DymZwFvW0=";
+    hash = "sha256-p+BDobGGRWtPELMpp9xWzya0IdSlXbXsqv/L0qy62Tg=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-IPQrqayhyQ/gmT6nK+TgDcUQ4mPrG9yiJJk6enBzybA=";
+    hash = "sha256-/I7pddi0aGeVzp2TLaCVax4VdSlRPQV01eQMQLg9a9g=";
   };
 
   nativeBuildInputs = [
