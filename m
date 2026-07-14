From: "Haseeb Majid" <hello@haseebmajid.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ketch: 0.10.0 -> 0.11.0
Date: Tue, 14 Jul 2026 20:15:53 +0000
Message-ID: <541929.patch.96f8ffbcff56@nixpkgs.nixlore.dev>
In-Reply-To: <541929@nixpkgs.nixlore.dev>
References: <541929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541929/commits/96f8ffbcff5661ae77043d95d52b94ac6f5fa5e6
X-GitHub-Login: hmajid2301
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
https://github.com/1broseidon/ketch/releases/tag/v0.11.0

Highlights:
- add federated multi-backend search with RRF fusion
- add Firecrawl and Keenable web search backends
- add `ketch extract` for HTML-to-Markdown conversion

Tested with:
- `nix build .#ketch`
- `./result/bin/ketch version`

Assisted-by: OpenAI GPT-5
---
 pkgs/by-name/ke/ketch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/ketch/package.nix b/pkgs/by-name/ke/ketch/package.nix
index 76ec50bf3157..a04b30e0f2a1 100644
--- a/pkgs/by-name/ke/ketch/package.nix
+++ b/pkgs/by-name/ke/ketch/package.nix
@@ -7,7 +7,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "ketch";
-  version = "0.10.0";
+  version = "0.11.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
     owner = "1broseidon";
     repo = "ketch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-m6KEPbNd13eJsNigJyGGlV2dt0bcZTZcDBCBh/l5rjY=";
+    hash = "sha256-QTi29NIeJbWF3JG2S1FKTK5V/Qwbj7+wcZjswoW/Bjc=";
   };
 
   vendorHash = "sha256-UsTR7+GSuxUQ0aBq8fv1M18LegeDqf/XoiyASQKe5EI=";
