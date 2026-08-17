From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tootik: 0.24.0 -> 0.24.1
Date: Mon, 17 Aug 2026 17:31:04 +0000
Message-ID: <553679.patch.eefa02d658c3@nixpkgs.nixlore.dev>
In-Reply-To: <553679@nixpkgs.nixlore.dev>
References: <553679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553679/commits/eefa02d658c35ee77afb3aa55283c145becb9354
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tootik/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/tootik/package.nix b/pkgs/by-name/to/tootik/package.nix
index 2add8d27d819..e69a2aba90fc 100644
--- a/pkgs/by-name/to/tootik/package.nix
+++ b/pkgs/by-name/to/tootik/package.nix
@@ -10,17 +10,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "tootik";
-  version = "0.24.0";
+  version = "0.24.1";
 
   src = fetchFromGitHub {
     owner = "dimkr";
     repo = "tootik";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DjlbWQ75/f9pfMhtHAeLF+5A/ma+DIFieq9qR86sV2E=";
+    hash = "sha256-WNvoY1SHjhH6nUz3L6GZ+yS+XHmcurjl7LahKtR44d8=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-SWQVuSLjHJsRYhAxHBAarIQ1MzhzN2uogiyWne918CI=";
+  vendorHash = "sha256-oNyN/az26DNYIfFvOE8zjIYqOCvo5ifndhgq1hwbHvM=";
 
   subPackages = [ "cmd/tootik" ];
 
