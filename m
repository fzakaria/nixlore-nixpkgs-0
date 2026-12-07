From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazelisk: 1.30.0 -> 1.31.0
Date: Mon, 07 Dec 2026 10:46:31 +0000
Message-ID: <598707.patch.4f646097bc49@nixpkgs.nixlore.dev>
In-Reply-To: <598707@nixpkgs.nixlore.dev>
References: <598707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598707/commits/4f646097bc4990327ead85f23229e6ab1f65076b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 237b6244328dd6faf64e6c147c688a0d75e25ecc)
---
 pkgs/by-name/ba/bazelisk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/bazelisk/package.nix b/pkgs/by-name/ba/bazelisk/package.nix
index 0d70941b1f53..1af195304a58 100644
--- a/pkgs/by-name/ba/bazelisk/package.nix
+++ b/pkgs/by-name/ba/bazelisk/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "bazelisk";
-  version = "1.30.0";
+  version = "1.31.0";
 
   src = fetchFromGitHub {
     owner = "bazelbuild";
     repo = "bazelisk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1WZuycxXZ7jiu7GX8ZfwcgnNEengGTUBN09jht+cTZA=";
+    hash = "sha256-axKP+88ELTRWPgkjYbQ5icLtVH7HeyoQ1ITAxAdkIS4=";
   };
 
-  vendorHash = "sha256-oycCqzUAn/lNFjeLjM+PQfYNscaTi5E9D7Pnv8jrO8M=";
+  vendorHash = "sha256-ISnsLuk3+FbpCiQmcyCuPq3vz2uVEawtto0F9NRo9vo=";
 
   ldflags = [
     "-s"
