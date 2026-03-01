From: "luojiyin" <luojiyin@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] fix: typo packge -> package in maintainers.nix
Date: Sun, 01 Mar 2026 06:02:31 +0000
Message-ID: <495442.patch.dbb1854400c7@nixpkgs.nixlore.dev>
In-Reply-To: <495442@nixpkgs.nixlore.dev>
References: <495442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495442/commits/dbb1854400c70e96af6ea057aa088013e9f57e98
X-GitHub-Login: luojiyin1987
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/eval/compare/maintainers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
index a0180e10f193..daecc1c154da 100644
--- a/ci/eval/compare/maintainers.nix
+++ b/ci/eval/compare/maintainers.nix
@@ -56,7 +56,7 @@ let
       }
     ))
     # No need to match up packages without maintainers with their files.
-    # This also filters out attributes where `packge = null`, which is the
+    # This also filters out attributes where `package = null`, which is the
     # case for libintl, for example.
     (lib.filter (pkg: pkg.users != [ ] || pkg.teams != [ ]))
   ];
