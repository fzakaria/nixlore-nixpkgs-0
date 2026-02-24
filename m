From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valkey: 9.0.2 -> 9.0.3
Date: Tue, 24 Feb 2026 04:33:36 +0000
Message-ID: <493557.patch.be9129363793@nixpkgs.nixlore.dev>
In-Reply-To: <493557@nixpkgs.nixlore.dev>
References: <493557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493557/commits/be9129363793a23a3d4bf863cf12fe9864a492af
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: https://github.com/valkey-io/valkey/compare/9.0.2...9.0.3
* changelog: https://github.com/valkey-io/valkey/releases/tag/9.0.3
---
 pkgs/by-name/va/valkey/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/valkey/package.nix b/pkgs/by-name/va/valkey/package.nix
index fbaafb427ebb..b11bcdfa4960 100644
--- a/pkgs/by-name/va/valkey/package.nix
+++ b/pkgs/by-name/va/valkey/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "valkey";
-  version = "9.0.2";
+  version = "9.0.3";
 
   src = fetchFromGitHub {
     owner = "valkey-io";
     repo = "valkey";
     rev = finalAttrs.version;
-    hash = "sha256-r0EbZn2j5QsKnt3PDq0+kTi49OyPQDtIyL8zhKkTP1M=";
+    hash = "sha256-cic4XBRFcSyttaMK6grzmi/RmrZiLRnYjMwGiU9teMw=";
   };
 
   patches = lib.optional useSystemJemalloc ./use_system_jemalloc.patch;
