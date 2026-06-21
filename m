From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] desync: add matshch to maintainers
Date: Sun, 21 Jun 2026 00:50:20 +0000
Message-ID: <533780.patch.a09c8da9515c@nixpkgs.nixlore.dev>
In-Reply-To: <533780@nixpkgs.nixlore.dev>
References: <533780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533780/commits/a09c8da9515cf10aa7c42ff277ed42abc5369079
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2ade855afcbc63f0f4b27015d88ec3fe6328a77c)
---
 pkgs/by-name/de/desync/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/desync/package.nix b/pkgs/by-name/de/desync/package.nix
index f31536d0d3cc..a46028bd8af0 100644
--- a/pkgs/by-name/de/desync/package.nix
+++ b/pkgs/by-name/de/desync/package.nix
@@ -27,6 +27,9 @@ buildGoModule rec {
     homepage = "https://github.com/folbricht/desync";
     changelog = "https://github.com/folbricht/desync/releases/tag/v${version}";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ chaduffy ];
+    maintainers = with lib.maintainers; [
+      chaduffy
+      matshch
+    ];
   };
 }
