From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests/cosmic: remove redundant package "installation" entry
Date: Sun, 07 Dec 2025 16:10:42 +0000
Message-ID: <468715.patch.98a473bf3b64@nixpkgs.nixlore.dev>
In-Reply-To: <468715@nixpkgs.nixlore.dev>
References: <468715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468715/commits/98a473bf3b64f128b4c8f897701ee80b2d6cf829
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS COSMIC module has included the `cosmic-reader` package in the
list of packages to make available by default. Remove redundant entry.
---
 nixos/tests/cosmic.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/tests/cosmic.nix b/nixos/tests/cosmic.nix
index 0f244611af25..3d2b838ab66e 100644
--- a/nixos/tests/cosmic.nix
+++ b/nixos/tests/cosmic.nix
@@ -42,8 +42,6 @@
       # infrastructure.
       jq
       lswt
-
-      cosmic-reader
     ];
 
     # So far, all COSMIC tests launch a few GUI applications. In doing
