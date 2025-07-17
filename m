From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opencode: remove "models-dev-data" from updateScript subpackages
Date: Thu, 17 Jul 2025 09:39:25 +0000
Message-ID: <426047.patch.266eab054718@nixpkgs.nixlore.dev>
In-Reply-To: <426047@nixpkgs.nixlore.dev>
References: <426047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426047/commits/266eab0547186335b92fca0a97fb80f9751de5d9
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Deleted the "--subpackage models-dev-data" entries from the updateScript extraArgs list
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
