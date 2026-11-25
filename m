From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/ccache: adopt
Date: Wed, 25 Nov 2026 05:03:55 +0000
Message-ID: <592824.patch.66d87942ef27@nixpkgs.nixlore.dev>
In-Reply-To: <592824@nixpkgs.nixlore.dev>
References: <592824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592824/commits/66d87942ef2713677b1b795c25fc689bcebc8446
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/ccache.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/programs/ccache.nix b/nixos/modules/programs/ccache.nix
index f6155ea8cd19..5685fab61382 100644
--- a/nixos/modules/programs/ccache.nix
+++ b/nixos/modules/programs/ccache.nix
@@ -193,4 +193,6 @@ in
       ];
     })
   ];
+
+  meta.maintainers = with lib.maintainers; [ rhendric ];
 }
