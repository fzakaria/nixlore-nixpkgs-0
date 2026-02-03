From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] valkey: 9.0.1 -> 9.0.2
Date: Tue, 03 Feb 2026 15:40:00 +0000
Message-ID: <486588.patch.0b20156f85de@nixpkgs.nixlore.dev>
In-Reply-To: <486588@nixpkgs.nixlore.dev>
References: <486588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486588/commits/0b20156f85de89965672c01d16004e61d564517a
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: https://github.com/valkey-io/valkey/compare/9.0.1...9.0.2
* changelog: https://github.com/valkey-io/valkey/releases/tag/9.0.2

Resolves: NixOS/nixpkgs#486582
---
 pkgs/by-name/va/valkey/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/valkey/package.nix b/pkgs/by-name/va/valkey/package.nix
index 76959d63576b..1e0380cab4c4 100644
--- a/pkgs/by-name/va/valkey/package.nix
+++ b/pkgs/by-name/va/valkey/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "valkey";
-  version = "9.0.1";
+  version = "9.0.2";
 
   src = fetchFromGitHub {
     owner = "valkey-io";
     repo = "valkey";
     rev = finalAttrs.version;
-    hash = "sha256-Y0jJIS2DSJWQJK0Uyzyb/WSHTE/uQZefRidf0hRQwNU=";
+    hash = "sha256-r0EbZn2j5QsKnt3PDq0+kTi49OyPQDtIyL8zhKkTP1M=";
   };
 
   patches = lib.optional useSystemJemalloc ./use_system_jemalloc.patch;
