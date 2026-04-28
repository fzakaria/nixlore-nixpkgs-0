From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotrue-supabase: 2.188.1 -> 2.189.0
Date: Tue, 28 Apr 2026 15:57:52 +0000
Message-ID: <514452.patch.59e88865df4e@nixpkgs.nixlore.dev>
In-Reply-To: <514452@nixpkgs.nixlore.dev>
References: <514452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514452/commits/59e88865df4ec30170ba2adcafac8cc4d8568238
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotrue-supabase/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gotrue-supabase/package.nix b/pkgs/by-name/go/gotrue-supabase/package.nix
index 549bd8953cd1..58d526e67b62 100644
--- a/pkgs/by-name/go/gotrue-supabase/package.nix
+++ b/pkgs/by-name/go/gotrue-supabase/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "auth";
-  version = "2.188.1";
+  version = "2.189.0";
 
   src = fetchFromGitHub {
     owner = "supabase";
     repo = "auth";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-3FR7fWrSocEOL7T0pzwt5XWC4jmXsQrCUQcBMfJZqBI=";
+    hash = "sha256-AcUfWMQpYmgdws8rt5XAr/VLoZIxzlIDm2ypxGsjjUo=";
   };
 
-  vendorHash = "sha256-sUQsUCapnNlVMuCMsgC3Pq2Z4Ooz2XO0dRnF1aqPH2I=";
+  vendorHash = "sha256-U8WP5KzkUOQLZAsiSzMxF+2mkL1e4Ss0XbUMfk5LyI4=";
 
   ldflags = [
     "-s"
