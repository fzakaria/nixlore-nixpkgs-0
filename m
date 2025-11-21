From: "mattkang" <2027430+mattkang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add mattkang
Date: Fri, 21 Nov 2025 17:12:02 +0000
Message-ID: <463811.patch.9f85e6a675ec@nixpkgs.nixlore.dev>
In-Reply-To: <463811@nixpkgs.nixlore.dev>
References: <463811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463811/commits/9f85e6a675ecae2eb0d8d3621400279a4aa8dcf7
X-GitHub-Login: mattkang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gurk-rs/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gu/gurk-rs/package.nix b/pkgs/by-name/gu/gurk-rs/package.nix
index 7177a187a1dc..a7bc66df06ef 100644
--- a/pkgs/by-name/gu/gurk-rs/package.nix
+++ b/pkgs/by-name/gu/gurk-rs/package.nix
@@ -64,6 +64,9 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "gurk";
     homepage = "https://github.com/boxdot/gurk-rs";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ devhell ];
+    maintainers = with lib.maintainers; [
+      devhell
+      mattkang
+    ];
   };
 }
