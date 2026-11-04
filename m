From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wahay: enable structuredAttrs
Date: Wed, 04 Nov 2026 17:55:58 +0000
Message-ID: <583260.patch.e22c3bc04242@nixpkgs.nixlore.dev>
In-Reply-To: <583260@nixpkgs.nixlore.dev>
References: <583260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583260/commits/e22c3bc04242a5440bd5e303bece1730d64d1537
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wahay/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wa/wahay/package.nix b/pkgs/by-name/wa/wahay/package.nix
index 5edf516cf744..998353b16442 100644
--- a/pkgs/by-name/wa/wahay/package.nix
+++ b/pkgs/by-name/wa/wahay/package.nix
@@ -19,6 +19,8 @@ buildGoModule (finalAttrs: {
   pname = "wahay";
   version = "0.2";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "digitalautonomy";
     repo = "wahay";
