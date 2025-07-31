From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] opencode: remove "models-dev-data" from updateScript subpackages
Date: Thu, 31 Jul 2025 12:07:52 +0000
Message-ID: <429828.patch.bcdd725cbce5@nixpkgs.nixlore.dev>
In-Reply-To: <429828@nixpkgs.nixlore.dev>
References: <429828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429828/commits/bcdd725cbce540d4b33ea93d23f353fa9d005c77
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Deleted the "--subpackage models-dev-data" entries from the updateScript extraArgs list

(cherry picked from commit 266eab0547186335b92fca0a97fb80f9751de5d9)
---
 pkgs/by-name/op/opencode/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 308413c71bba..4776696291c7 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -164,8 +164,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         "tui"
         "--subpackage"
         "node_modules"
-        "--subpackage"
-        "models-dev-data"
       ];
     };
   };
