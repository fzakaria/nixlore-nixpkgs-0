From: "Scott Stephens" <stephens.js@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tpm2-tss: add scottstephens to maintainers
Date: Wed, 15 Oct 2025 16:28:19 +0000
Message-ID: <452305.patch.7f6efaf59cfc@nixpkgs.nixlore.dev>
In-Reply-To: <452305@nixpkgs.nixlore.dev>
References: <452305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452305/commits/7f6efaf59cfc0269ff2181b1eaa3b638616eb118
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tpm2-tss/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
index 524a3c1a8657..87a13c7fc75b 100644
--- a/pkgs/development/libraries/tpm2-tss/default.nix
+++ b/pkgs/development/libraries/tpm2-tss/default.nix
@@ -171,6 +171,9 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/tpm2-software/tpm2-tss";
     license = licenses.bsd2;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ baloo ];
+    maintainers = with maintainers; [
+      baloo
+      scottstephens
+    ];
   };
 })
