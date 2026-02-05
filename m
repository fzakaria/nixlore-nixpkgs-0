From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] termpicker: 1.5.2 -> 1.5.3
Date: Thu, 05 Feb 2026 16:52:01 +0000
Message-ID: <487343.patch.60ccca97ab33@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/60ccca97ab3354b8bf471e6bafdde95bf8dd6d38
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termpicker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/termpicker/package.nix b/pkgs/by-name/te/termpicker/package.nix
index 8203dfa52140..b26454c6e4b8 100644
--- a/pkgs/by-name/te/termpicker/package.nix
+++ b/pkgs/by-name/te/termpicker/package.nix
@@ -12,14 +12,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "termpicker";
-  version = "1.5.2";
+  version = "1.5.3";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "ChausseBenjamin";
     repo = "termpicker";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tUmd+GotimE8CrL6sJG7+uREnZAUsd2fEkH31575hFc=";
+    hash = "sha256-WUSuNcxEyeDwIEyzWSFqdBi/J0FlaHeZ2ELHpj2kwug=";
   };
 
   vendorHash = "sha256-M5YZaJdv9D8NkwD+T8tAtGH5P4IKcgjqpUoKVfLo+C0=";
