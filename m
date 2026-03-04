From: "Cassie" <37855219+CodeF53@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] godsvg: adopt
Date: Wed, 04 Mar 2026 05:04:26 +0000
Message-ID: <496479.patch.9b6a3e423f00@nixpkgs.nixlore.dev>
In-Reply-To: <496479@nixpkgs.nixlore.dev>
References: <496479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496479/commits/9b6a3e423f000c0342febe00c476e05309e76af2
X-GitHub-Login: CodeF53
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/godsvg/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/godsvg/package.nix b/pkgs/by-name/go/godsvg/package.nix
index 9a1be11e540c..5065e77b2684 100644
--- a/pkgs/by-name/go/godsvg/package.nix
+++ b/pkgs/by-name/go/godsvg/package.nix
@@ -75,6 +75,9 @@ stdenv.mkDerivation (finalAttrs: {
       "aarch64-darwin"
     ];
     mainProgram = "godsvg";
-    maintainers = [ lib.maintainers.mochienya ];
+    maintainers = with lib.maintainers; [
+      mochienya
+      CodeF53
+    ];
   };
 })
