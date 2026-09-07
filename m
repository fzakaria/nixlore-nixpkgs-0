From: "Oliver Davies" <oliver@oliverdavies.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sculpin4: 4.0.0-alpha2 -> 4.0.0-alpha3
Date: Mon, 07 Sep 2026 11:10:31 +0000
Message-ID: <560840.patch.fcec934ba09e@nixpkgs.nixlore.dev>
In-Reply-To: <560840@nixpkgs.nixlore.dev>
References: <560840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560840/commits/fcec934ba09e487001b9a3209a76851a315d0fe7
X-GitHub-Login: opdavies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/sculpin4/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/sculpin4/package.nix b/pkgs/by-name/sc/sculpin4/package.nix
index 22c7f73c8c0c..9a60aa37e603 100644
--- a/pkgs/by-name/sc/sculpin4/package.nix
+++ b/pkgs/by-name/sc/sculpin4/package.nix
@@ -9,18 +9,18 @@ php.buildComposerProject2 rec {
   __structuredAttrs = true;
 
   pname = "sculpin4";
-  version = "4.0.0-alpha2";
+  version = "4.0.0-alpha3";
 
   src = fetchFromGitHub {
     owner = "sculpin";
     repo = "sculpin";
     tag = version;
-    hash = "sha256-2ZyV889Sk0xrBjjPUtVS06kDSN+AgLz+dqFDKk3hEH0=";
+    hash = "sha256-4qydUKqi5sPrYKXScND7XwdFItLlud8/VvMla4UOdm0=";
   };
 
   php = php85;
 
-  vendorHash = "sha256-WbvXS5ZJg9V0UGglkMiOS5pnztDE3gUxpkflMpSUbi4=";
+  vendorHash = "sha256-LO8UBz1+LWoLd13bjL26Mq0zsxzhaanhES/OrM419iA=";
 
   meta = {
     description = "PHP static site generator";
