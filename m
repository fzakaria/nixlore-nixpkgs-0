From: "Mix" <32300164+mnixry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xcp: fix changelog url
Date: Thu, 05 Nov 2026 08:39:39 +0000
Message-ID: <583515.patch.4b2001f2116d@nixpkgs.nixlore.dev>
In-Reply-To: <583515@nixpkgs.nixlore.dev>
References: <583515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583515/commits/4b2001f2116da2fef98828e9258aaba907a7f14e
X-GitHub-Login: mnixry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream release tags are named `xcp-v<version>`, so the previous
`v<version>` link pointed to a non-existent release page.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/xc/xcp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xc/xcp/package.nix b/pkgs/by-name/xc/xcp/package.nix
index 79cb072384a9..94d998c6660d 100644
--- a/pkgs/by-name/xc/xcp/package.nix
+++ b/pkgs/by-name/xc/xcp/package.nix
@@ -74,7 +74,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Extended cp(1)";
     homepage = "https://github.com/tarka/xcp";
-    changelog = "https://github.com/tarka/xcp/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/tarka/xcp/releases/tag/xcp-v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     maintainers = [ ];
     mainProgram = "xcp";
