From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgrok: 1.7.0 -> 1.8.0
Date: Sun, 15 Nov 2026 13:47:38 +0000
Message-ID: <588604.patch.5e0ea98988d6@nixpkgs.nixlore.dev>
In-Reply-To: <588604@nixpkgs.nixlore.dev>
References: <588604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588604/commits/5e0ea98988d671fcaa348164dfb29b119691fa91
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgrok/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pg/pgrok/package.nix b/pkgs/by-name/pg/pgrok/package.nix
index e0870337fd64..4a1473dca260 100644
--- a/pkgs/by-name/pg/pgrok/package.nix
+++ b/pkgs/by-name/pg/pgrok/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "pgrok";
-  version = "1.7.0";
+  version = "1.8.0";
 
   src = fetchFromGitHub {
     owner = "pgrok";
     repo = "pgrok";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uMHeVxAGmAEIOfCK9SEFsL7GZZIUNMYdoV8XeHjXmWc=";
+    hash = "sha256-Ru/YoyzmenLqs23KXT3aiJMzhvWe9Y/mBNs3Okrum78=";
   };
 
   outputs = [
@@ -54,7 +54,7 @@ buildGoModule (finalAttrs: {
     hash = "sha256-8CLAtxqNgcVIUw4RKAy6jKlErmkgZYyVYFdrD+jyfAA=";
   };
 
-  vendorHash = "sha256-fhyyyXHUJsIWiCZbqtLZZRuIG9hb0LAkSo7lKW0i8Sk";
+  vendorHash = "sha256-aRQJMUAIVqo3KTiG93inQYAdO07SgVUfAQvKXFYQoMU=";
 
   ldflags = [
     "-s"
