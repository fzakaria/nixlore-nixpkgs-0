From: "Fea" <feathecutie@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wac-cli: fix `name` -> `pname`
Date: Fri, 14 Nov 2025 00:31:12 +0000
Message-ID: <461409.patch.f6cd174cc115@nixpkgs.nixlore.dev>
In-Reply-To: <461409@nixpkgs.nixlore.dev>
References: <461409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461409/commits/f6cd174cc115ac1f387da374376be357e08d9cf2
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wac-cli/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/wac-cli/package.nix b/pkgs/by-name/wa/wac-cli/package.nix
index e5666df0aa99..689961864310 100644
--- a/pkgs/by-name/wa/wac-cli/package.nix
+++ b/pkgs/by-name/wa/wac-cli/package.nix
@@ -6,8 +6,9 @@
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
-  name = "wac-cli";
+  pname = "wac-cli";
   version = "0.7.0";
+
   src = fetchFromGitHub {
     owner = "bytecodealliance";
     repo = "wac";
