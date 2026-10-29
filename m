From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jactionlint: 2.3.0 -> 2.4.0
Date: Thu, 29 Oct 2026 18:24:27 +0000
Message-ID: <580628.patch.c9cfeffcc049@nixpkgs.nixlore.dev>
In-Reply-To: <580628@nixpkgs.nixlore.dev>
References: <580628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580628/commits/c9cfeffcc0499ffd986e3aa847a75d0a60e3acc0
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release stops false positives in the `artipacked` and
`dependabot-syntax` checks. It also stops the "inconsistent
fingerprint" warning that code scanning gives for jactionlint SARIF
output.

Changelog: https://github.com/jdx/jactionlint/releases/tag/v2.4.0

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ja/jactionlint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ja/jactionlint/package.nix b/pkgs/by-name/ja/jactionlint/package.nix
index 9dfdfe2aac4a..4b1a789ceb40 100644
--- a/pkgs/by-name/ja/jactionlint/package.nix
+++ b/pkgs/by-name/ja/jactionlint/package.nix
@@ -11,17 +11,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "jactionlint";
-  version = "2.3.0";
+  version = "2.4.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "jactionlint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/gCh+9NmRDsoqrcLl287qxmpiLnb2hF3vb2KTNP+BXM=";
+    hash = "sha256-biLyemR356UmjpE8ckN922WgF7WxByrfVs79Y8KQTTw=";
   };
 
-  vendorHash = "sha256-SnP9Siop3zgGrVMuHU2IOqDkPKnfyJZVxUB/iBV8hIA=";
+  vendorHash = "sha256-jf7hKPnaSl4iTYT0mtRRAEmgLKAA/lj0vSVoO9+iOvw=";
 
   ldflags = [
     "-s"
