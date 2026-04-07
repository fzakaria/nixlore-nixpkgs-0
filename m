From: "Joseph LaFreniere" <git@lafreniere.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tsgolint: 0.19.0 -> 0.20.0
Date: Tue, 07 Apr 2026 20:45:57 +0000
Message-ID: <507720.patch.7c29d99cd3d9@nixpkgs.nixlore.dev>
In-Reply-To: <507720@nixpkgs.nixlore.dev>
References: <507720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507720/commits/7c29d99cd3d9c8ef23136a984a178ed96e4efd52
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/oxc-project/tsgolint/releases/tag/v0.20.0
---
 pkgs/by-name/ts/tsgolint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ts/tsgolint/package.nix b/pkgs/by-name/ts/tsgolint/package.nix
index 972afea18375..710ca82eb15d 100644
--- a/pkgs/by-name/ts/tsgolint/package.nix
+++ b/pkgs/by-name/ts/tsgolint/package.nix
@@ -8,13 +8,13 @@
 
 buildGo126Module (finalAttrs: {
   pname = "tsgolint";
-  version = "0.19.0";
+  version = "0.20.0";
 
   src = fetchFromGitHub {
     owner = "oxc-project";
     repo = "tsgolint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-f7X/aOaINVLJslOowHoqIL4AmSZjaO7feCGs4df7Kfg=";
+    hash = "sha256-b89t4tyh9eupl0k47VbPTlP8XdbaKwovBGpUsRZBa28=";
     fetchSubmodules = true;
   };
 
