From: "Ch4s3r" <patrick.lampe.dittmer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] headroom-ai: add h2 dep for httpx http2 support
Date: Tue, 09 Jun 2026 14:27:17 +0000
Message-ID: <529964.patch.844e888f7784@nixpkgs.nixlore.dev>
In-Reply-To: <529964@nixpkgs.nixlore.dev>
References: <529964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529964/commits/844e888f7784b288c2411c53113f217cfcc8e267
X-GitHub-Login: Ch4s3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Sonnet 4.6 <noreply@anthropic.com>
---
 pkgs/development/python-modules/headroom/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/headroom/default.nix b/pkgs/development/python-modules/headroom/default.nix
index f15354ef8d50..3cb239a51cab 100644
--- a/pkgs/development/python-modules/headroom/default.nix
+++ b/pkgs/development/python-modules/headroom/default.nix
@@ -13,6 +13,7 @@
   # dependencies
   click,
   fastapi,
+  h2,
   httpx,
   litellm,
   opentelemetry-api,
@@ -70,6 +71,7 @@ buildPythonPackage (finalAttrs: {
     ast-grep-cli
     click
     fastapi
+    h2
     httpx
     litellm
     opentelemetry-api
