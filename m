From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazelisk: 1.30.0 -> 1.31.0
Date: Fri, 27 Nov 2026 00:22:27 +0000
Message-ID: <593920.patch.237b6244328d@nixpkgs.nixlore.dev>
In-Reply-To: <593920@nixpkgs.nixlore.dev>
References: <593920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593920/commits/237b6244328dd6faf64e6c147c688a0d75e25ecc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
