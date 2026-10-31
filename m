From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] aws-lc: enable structuredAttrs and strictDeps
Date: Sat, 31 Oct 2026 21:26:35 +0000
Message-ID: <581545.patch.c99e85bc6b5e@nixpkgs.nixlore.dev>
In-Reply-To: <581545@nixpkgs.nixlore.dev>
References: <581545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581545/commits/c99e85bc6b5e8d2e828b063646edafeaa92a4acd
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-lc/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index d97cf6e458cc..a01994a7dd88 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -14,6 +14,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "aws-lc";
   version = "5.12.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-lc";
