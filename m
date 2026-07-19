From: "k" <kashinathks@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] tokentopper: enable structured attributes
Date: Sun, 19 Jul 2026 06:41:04 +0000
Message-ID: <543426.patch.266f2b08ea58@nixpkgs.nixlore.dev>
In-Reply-To: <543426@nixpkgs.nixlore.dev>
References: <543426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543426/commits/266f2b08ea58e9d2c6f4e28accc5abedd1894a9b
X-GitHub-Login: Juskashi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/to/tokentopper/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/to/tokentopper/package.nix b/pkgs/by-name/to/tokentopper/package.nix
index 9b6ed81bb830..519c35e2136f 100644
--- a/pkgs/by-name/to/tokentopper/package.nix
+++ b/pkgs/by-name/to/tokentopper/package.nix
@@ -12,6 +12,7 @@
 buildNpmPackage (finalAttrs: {
   pname = "tokentopper";
   version = "0.5.1";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Kalmantic";
