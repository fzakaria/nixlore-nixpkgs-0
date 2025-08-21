From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ci: reformat comment
Date: Thu, 21 Aug 2025 17:36:49 +0000
Message-ID: <435622.patch.2c55a15c1e83@nixpkgs.nixlore.dev>
In-Reply-To: <435622@nixpkgs.nixlore.dev>
References: <435622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435622/commits/2c55a15c1e83956d54f0f63c9053b9505f92b1a8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use one sentence per line.

(cherry picked from commit 1974b7e30c98d1dc1279c3ef4a801d7eb5a86c43)
---
 ci/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/ci/default.nix b/ci/default.nix
index 9be9aa93aea7..a38d2dae539e 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -60,8 +60,7 @@ let
 
         programs.keep-sorted.enable = true;
 
-        # This uses nixfmt underneath,
-        # the default formatter for Nix code.
+        # This uses nixfmt underneath, the default formatter for Nix code.
         # See https://github.com/NixOS/nixfmt
         programs.nixfmt.enable = true;
 
