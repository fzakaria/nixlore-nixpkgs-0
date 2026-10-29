From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _9router: 0.5.104 -> 0.5.112
Date: Thu, 29 Oct 2026 00:29:24 +0000
Message-ID: <580311.patch.fc1958a52e77@nixpkgs.nixlore.dev>
In-Reply-To: <580311@nixpkgs.nixlore.dev>
References: <580311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580311/commits/fc1958a52e779701771d80974f87100c6ce1c807
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_9/_9router/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/_9/_9router/package.nix b/pkgs/by-name/_9/_9router/package.nix
index 14a97ba65c6d..135057e4533a 100644
--- a/pkgs/by-name/_9/_9router/package.nix
+++ b/pkgs/by-name/_9/_9router/package.nix
@@ -9,11 +9,11 @@ buildNpmPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "9router";
-  version = "0.5.104";
+  version = "0.5.112";
 
   src = fetchzip {
     url = "https://registry.npmjs.org/9router/-/9router-${finalAttrs.version}.tgz";
-    hash = "sha256-vINSTHwFbR/0bY0sS32P2mlknxAEG6th0xrMKCBFXVE=";
+    hash = "sha256-XEtAwfDUOVlKTRm/P+O+9smDpBzf5Lj3edXEm1DcvdE=";
   };
 
   npmDepsHash = "sha256-R3RFTB7Trm75fbVsCtFo+wb/jRTrIG4ZC5kKDQdQHKo=";
