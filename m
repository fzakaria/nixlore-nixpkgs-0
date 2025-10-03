From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-ext-applet-caffeine: 2025-09-29 -> 0-unstable-2025-09-29
Date: Fri, 03 Oct 2025 00:58:01 +0000
Message-ID: <448109.patch.9621932bea53@nixpkgs.nixlore.dev>
In-Reply-To: <448109@nixpkgs.nixlore.dev>
References: <448109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448109/commits/9621932bea535677900c15c47dbc1a32f8ee9353
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-ext-applet-caffeine/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-ext-applet-caffeine/package.nix b/pkgs/by-name/co/cosmic-ext-applet-caffeine/package.nix
index c219968bdb6f..306b8fd12279 100644
--- a/pkgs/by-name/co/cosmic-ext-applet-caffeine/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-applet-caffeine/package.nix
@@ -9,7 +9,7 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "cosmic-ext-applet-caffeine";
-  version = "2025-09-29";
+  version = "0-unstable-2025-09-29";
 
   src = fetchFromGitHub {
     owner = "tropicbliss";
