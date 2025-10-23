From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netlify-cli: add issue link
Date: Thu, 23 Oct 2025 19:32:23 +0000
Message-ID: <455008.patch.80e2fcd3ec34@nixpkgs.nixlore.dev>
In-Reply-To: <455008@nixpkgs.nixlore.dev>
References: <455008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455008/commits/80e2fcd3ec34b74a67905db8b52ddd723b56ae16
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d9ab8762935861e148d63ce078c35265a52fbe18)
---
 pkgs/by-name/ne/netlify-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/netlify-cli/package.nix b/pkgs/by-name/ne/netlify-cli/package.nix
index ceda6d70bf65..cdb3a637e605 100644
--- a/pkgs/by-name/ne/netlify-cli/package.nix
+++ b/pkgs/by-name/ne/netlify-cli/package.nix
@@ -22,6 +22,7 @@ buildNpmPackage rec {
 
   # Prevent postinstall script from running before package is built
   # See https://github.com/netlify/cli/blob/v23.9.2/scripts/postinstall.js#L70
+  # This currently breaks completions: https://github.com/NixOS/nixpkgs/issues/455005
   postPatch = ''
     touch .git
   '';
