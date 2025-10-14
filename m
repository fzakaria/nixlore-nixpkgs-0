From: "Scott Stephens" <stephens.js@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tpm2: add scottstephens as maintainer
Date: Tue, 14 Oct 2025 17:03:17 +0000
Message-ID: <452002.patch.6367bb616bad@nixpkgs.nixlore.dev>
In-Reply-To: <452002@nixpkgs.nixlore.dev>
References: <452002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452002/commits/6367bb616bad17d2003d3316774ac0422f1a83d9
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/tpm2.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
index a8e6efdc780f..29eece1ef794 100644
--- a/nixos/modules/security/tpm2.nix
+++ b/nixos/modules/security/tpm2.nix
@@ -388,5 +388,8 @@ in
   );
 
   meta.doc = ./tpm2.md;
-  meta.maintainers = with lib.maintainers; [ lschuermann ];
+  meta.maintainers = with lib.maintainers; [
+    lschuermann
+    scottstephens
+  ];
 }
