From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dcp: 0.25.13 -> 0.27.4
Date: Sun, 15 Nov 2026 00:26:59 +0000
Message-ID: <588410.patch.d9d442bcd198@nixpkgs.nixlore.dev>
In-Reply-To: <588410@nixpkgs.nixlore.dev>
References: <588410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588410/commits/d9d442bcd1986e041e626a4e55f5697f82611384
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dc/dcp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dc/dcp/package.nix b/pkgs/by-name/dc/dcp/package.nix
index ca68a3069adc..f2e14b154854 100644
--- a/pkgs/by-name/dc/dcp/package.nix
+++ b/pkgs/by-name/dc/dcp/package.nix
@@ -15,16 +15,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "dcp";
-  version = "0.25.13";
+  version = "0.27.4";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "dcp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dbgvKAsUw6950ig1/eUewUS++P803Bdg5qYmFYnqaGQ=";
+    hash = "sha256-yzog2KPKSZAsiPUIenkMOpjh40aOiGtBTJb5nE4tZF8=";
   };
 
-  vendorHash = "sha256-WBre4iBMYzx1unqz9+F1wDogYbPEsm3DyUgeceB8yko=";
+  vendorHash = "sha256-Aq7yj3CJ9OiyEi7rEHWpOn9nkshcWrCMASzt5a2lvsI=";
 
   # This is required so we:
   # - Delete an inconsistent vendor directory from upstream
