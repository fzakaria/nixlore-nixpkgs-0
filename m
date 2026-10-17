From: "otakutyrant" <otakutyrant@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zhongdou-sans: 3.000 -> 3.001
Date: Sat, 17 Oct 2026 09:01:27 +0000
Message-ID: <575190.patch.501687ddb532@nixpkgs.nixlore.dev>
In-Reply-To: <575190@nixpkgs.nixlore.dev>
References: <575190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575190/commits/501687ddb532ac6ca709bed3131466e81c95a957
X-GitHub-Login: otakutyrant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/zh/zhongdou-sans/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zh/zhongdou-sans/package.nix b/pkgs/by-name/zh/zhongdou-sans/package.nix
index 7ada15b6a93b..b74f9c1a4fad 100644
--- a/pkgs/by-name/zh/zhongdou-sans/package.nix
+++ b/pkgs/by-name/zh/zhongdou-sans/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "zhongdou-sans";
-  version = "3.000";
+  version = "3.001";
 
   # New nixpkgs packages use structured derivation attributes for safer builds.
   __structuredAttrs = true;
@@ -16,7 +16,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "otakutyrant";
     repo = "Zhongdou-Sans";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jZPcmT5mqG6WAVEaq3QOpawMBQjx5M5H/TWBHgXMxc0=";
+    hash = "sha256-0wk9OLPhlQbtFKPIWU3Pp/ursAyxvI7r5AzABG57LQs=";
   };
 
   strictDeps = true;
