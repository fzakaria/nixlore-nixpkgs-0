From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deadcode: add cpcloud as maintainer
Date: Sun, 01 Mar 2026 11:29:11 +0000
Message-ID: <495493.patch.edabcf479163@nixpkgs.nixlore.dev>
In-Reply-To: <495493@nixpkgs.nixlore.dev>
References: <495493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495493/commits/edabcf47916388da66eba2f19ddaf82c7700e5da
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deadcode/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/de/deadcode/package.nix b/pkgs/by-name/de/deadcode/package.nix
index 6fb66ffc8d6c..f398098044d2 100644
--- a/pkgs/by-name/de/deadcode/package.nix
+++ b/pkgs/by-name/de/deadcode/package.nix
@@ -23,6 +23,7 @@ buildGoModule (finalAttrs: {
     description = "Find unreachable functions in Go programs";
     homepage = "https://pkg.go.dev/golang.org/x/tools/cmd/deadcode";
     license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ cpcloud ];
     mainProgram = "deadcode";
   };
 })
