From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ci/default.nix: nixfmt-rfc-style -> nixfmt
Date: Mon, 21 Jul 2025 07:27:58 +0000
Message-ID: <427082.patch.519e9a8aa1a1@nixpkgs.nixlore.dev>
In-Reply-To: <427082@nixpkgs.nixlore.dev>
References: <427082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427082/commits/519e9a8aa1a13d88637172f7eb414b2aa551bfb4
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was changed a tad early, technically it should have been changed
with the pinned nixpkgs for CI only.

(cherry picked from commit d1a4769b38bad1538d8b7aab3d337809f5bb5bd3)
---
 ci/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/default.nix b/ci/default.nix
index 42eeadc67def..68fce29901a0 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -49,7 +49,7 @@ let
 
         programs.keep-sorted.enable = true;
 
-        # This uses nixfmt-rfc-style underneath,
+        # This uses nixfmt underneath,
         # the default formatter for Nix code.
         # See https://github.com/NixOS/nixfmt
         programs.nixfmt.enable = true;
