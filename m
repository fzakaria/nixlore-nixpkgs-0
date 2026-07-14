From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] claude-code: remove x86_64-darwin
Date: Tue, 14 Jul 2026 06:23:53 +0000
Message-ID: <541709.patch.6bf8502dae4e@nixpkgs.nixlore.dev>
In-Reply-To: <541709@nixpkgs.nixlore.dev>
References: <541709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541709/commits/6bf8502dae4ed277de7151799578d4f64cd66bc7
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs 26.11 has dropped support for x86_64-darwin, so the platform can
no longer be evaluated.

Assisted-by: Claude Code (Claude Opus 4.8)
---
 pkgs/by-name/cl/claude-code/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
index ccf91a8aab7d..4eba181c8c9c 100644
--- a/pkgs/by-name/cl/claude-code/package.nix
+++ b/pkgs/by-name/cl/claude-code/package.nix
@@ -97,7 +97,6 @@ stdenv.mkDerivation (finalAttrs: {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = [
       "aarch64-darwin"
-      "x86_64-darwin"
       "aarch64-linux"
       "x86_64-linux"
     ];
