From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unordered_dense: 4.9.2 -> 4.11.0
Date: Fri, 04 Sep 2026 06:52:42 +0000
Message-ID: <559766.patch.5977edcc8288@nixpkgs.nixlore.dev>
In-Reply-To: <559766@nixpkgs.nixlore.dev>
References: <559766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559766/commits/5977edcc828872920d74caa1a9d47d7a9703e22a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unordered_dense/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unordered_dense/package.nix b/pkgs/by-name/un/unordered_dense/package.nix
index 10039d98deba..7c77c9ba4e19 100644
--- a/pkgs/by-name/un/unordered_dense/package.nix
+++ b/pkgs/by-name/un/unordered_dense/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "unordered_dense";
-  version = "4.9.2";
+  version = "4.11.0";
 
   src = fetchFromGitHub {
     owner = "martinus";
     repo = "unordered_dense";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ksAcGi3gbs809kuWkug9FYRXoOkvmI6XO9NdLmxFpVg=";
+    hash = "sha256-lGAiocZ5fi5NmLESPtaQh7cGIaVKtxi6ABm5gl8CbCU=";
   };
 
   nativeBuildInputs = [ cmake ];
