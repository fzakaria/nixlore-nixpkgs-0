From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/38] poly: enable structuredAttrs and strictDeps
Date: Fri, 20 Nov 2026 18:47:02 +0000
Message-ID: <590958.patch.bd525513194b@nixpkgs.nixlore.dev>
In-Reply-To: <590958@nixpkgs.nixlore.dev>
References: <590958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590958/commits/bd525513194b8021940f207160d8b5f9f7b98085
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2-Sol)
---
 pkgs/by-name/po/poly/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/po/poly/package.nix b/pkgs/by-name/po/poly/package.nix
index b597276cf40d..1a0e8ed6a918 100644
--- a/pkgs/by-name/po/poly/package.nix
+++ b/pkgs/by-name/po/poly/package.nix
@@ -6,6 +6,9 @@
 }:
 
 stdenvNoCC.mkDerivation {
+  __structuredAttrs = true;
+  strictDeps = true;
+
   pname = "poly";
   version = "0-unstable-2026-03-25";
 
