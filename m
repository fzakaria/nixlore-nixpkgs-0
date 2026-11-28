From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gogcli: 0.48.1 -> 0.48.2
Date: Sat, 28 Nov 2026 22:09:46 +0000
Message-ID: <594744.patch.458850206044@nixpkgs.nixlore.dev>
In-Reply-To: <594744@nixpkgs.nixlore.dev>
References: <594744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594744/commits/4588502060446d497e6128ab360196f73b940d5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gogcli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gogcli/package.nix b/pkgs/by-name/go/gogcli/package.nix
index d63dc37bb863..fa44aa8fe5f4 100644
--- a/pkgs/by-name/go/gogcli/package.nix
+++ b/pkgs/by-name/go/gogcli/package.nix
@@ -7,16 +7,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "gogcli";
-  version = "0.48.1";
+  version = "0.48.2";
 
   src = fetchFromGitHub {
     owner = "openclaw";
     repo = "gogcli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jsyXBhLTImA1pIQ/MyHrq672Sp+glj3pYbmxMMRKXd8=";
+    hash = "sha256-M6Dt5IzpWPbjrJ0Iryeub0l5uCMCxzeyiw1u0drKOK8=";
   };
 
-  vendorHash = "sha256-18pPtme/0QoeX1PkCdlhWStX3MYJT83ULHSJI3RIOlo=";
+  vendorHash = "sha256-ZDKRGXRFfjMp1z/aV4gBjmHY8AjCfFU3Ath8t4bwjNA=";
 
   subPackages = [ "cmd/gog" ];
 
