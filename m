From: "Robert Schaffar-Taurok" <robert@projektbuero.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gogcli: 0.37.0 -> 0.38.1
Date: Thu, 27 Aug 2026 14:26:08 +0000
Message-ID: <557070.patch.6dbb5d930483@nixpkgs.nixlore.dev>
In-Reply-To: <557070@nixpkgs.nixlore.dev>
References: <557070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557070/commits/6dbb5d930483f1479cc4f4f32e73a0fe3cd568ff
X-GitHub-Login: rschaffar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openclaw/gogcli/compare/v0.37.0...v0.38.1

Changelog:
- 0.38.1: https://github.com/openclaw/gogcli/blob/v0.38.1/CHANGELOG.md#0381---2026-08-25
- 0.38.0: https://github.com/openclaw/gogcli/blob/v0.38.1/CHANGELOG.md#0380---2026-08-25

Assisted-by: pi (openai-codex/gpt-5.6-sol)
---
 pkgs/by-name/go/gogcli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gogcli/package.nix b/pkgs/by-name/go/gogcli/package.nix
index 8fe979ecb36c..44a08a95bdb9 100644
--- a/pkgs/by-name/go/gogcli/package.nix
+++ b/pkgs/by-name/go/gogcli/package.nix
@@ -7,13 +7,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "gogcli";
-  version = "0.37.0";
+  version = "0.38.1";
 
   src = fetchFromGitHub {
     owner = "openclaw";
     repo = "gogcli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UQa9Z7zv2IuH7GL1udNee2F+uB2BAZA5a0/2XtFcBWg=";
+    hash = "sha256-AaChyDvbMnPkWkBCnpISQm8U2WjXvwBSCfuN6fuIHaY=";
   };
 
   vendorHash = "sha256-+Nbuwok3dY/82gUDKeGgrC0F1ZqXSW8IpV6Q1yzIPvo=";
