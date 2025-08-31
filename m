From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] paratest: adopt
Date: Sun, 31 Aug 2025 14:43:16 +0000
Message-ID: <438932.patch.889f4c8480f5@nixpkgs.nixlore.dev>
In-Reply-To: <438932@nixpkgs.nixlore.dev>
References: <438932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438932/commits/889f4c8480f5091169eebf3bb3d5b37f29697e69
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paratest/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/paratest/package.nix b/pkgs/by-name/pa/paratest/package.nix
index 36f49d6db14a..63b41a6a5a8a 100644
--- a/pkgs/by-name/pa/paratest/package.nix
+++ b/pkgs/by-name/pa/paratest/package.nix
@@ -32,6 +32,6 @@
       homepage = "https://github.com/paratestphp/paratest";
       license = lib.licenses.mit;
       mainProgram = "paratest";
-      teams = [ lib.teams.php ];
+      maintainers = [ lib.maintainers.patka ];
     };
   })
