From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] fasm-bin: enable structuredAttrs and strictDeps
Date: Mon, 23 Nov 2026 21:25:11 +0000
Message-ID: <592270.patch.551b45b29683@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/551b45b296830e2dfa16ceb6ced8c9a4f49d3570
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2-Sol)
---
 pkgs/by-name/fa/fasm-bin/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fa/fasm-bin/package.nix b/pkgs/by-name/fa/fasm-bin/package.nix
index 21a40595f6a9..5b80419e63fb 100644
--- a/pkgs/by-name/fa/fasm-bin/package.nix
+++ b/pkgs/by-name/fa/fasm-bin/package.nix
@@ -8,6 +8,9 @@
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  strictDeps = true;
+
   pname = "fasm-bin";
   version = "1.73.35";
 
