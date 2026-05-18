From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bigquery-emulator: 0.6.6 -> 0.8.1
Date: Mon, 18 May 2026 17:11:51 +0000
Message-ID: <521637.patch.f6484bc1fb9a@nixpkgs.nixlore.dev>
In-Reply-To: <521637@nixpkgs.nixlore.dev>
References: <521637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521637/commits/f6484bc1fb9adcf4d23e805c35b2f5a78627bbba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bigquery-emulator/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/bigquery-emulator/package.nix b/pkgs/by-name/bi/bigquery-emulator/package.nix
index 86d4fb10f9ea..8922c9217508 100644
--- a/pkgs/by-name/bi/bigquery-emulator/package.nix
+++ b/pkgs/by-name/bi/bigquery-emulator/package.nix
@@ -10,17 +10,17 @@ buildGoModule.override
     stdenv = pkgs.clangStdenv;
   }
   (finalAttrs: {
-    version = "0.6.6";
+    version = "0.8.1";
     pname = "bigquery-emulator";
 
     src = fetchFromGitHub {
       owner = "goccy";
       repo = "bigquery-emulator";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-iAVbxbm1G7FIWTB5g6Ff8h2dZjZssONA2MOCGuvK180=";
+      hash = "sha256-/IwuXbw1Kaqji3UCTaCmAxZS2ZvX3SABYwjclA2f6eg=";
     };
 
-    vendorHash = "sha256-TQlsivudutyPFW+3HHX7rYuoB5wafmDTAO1TElO/8pc=";
+    vendorHash = "sha256-xfqXW1LukyCLMIl80FsjjhMfEymFnVY3VKtowmE7I4I=";
 
     postPatch = ''
       # main module does not contain package
