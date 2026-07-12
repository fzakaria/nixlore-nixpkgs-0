From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gittuf: add anish as maintainer
Date: Sun, 12 Jul 2026 18:15:03 +0000
Message-ID: <541131.patch.c60691afdc92@nixpkgs.nixlore.dev>
In-Reply-To: <541131@nixpkgs.nixlore.dev>
References: <541131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541131/commits/c60691afdc92f588a5dfa5f28a4c4136f49d0e76
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
(cherry picked from commit dae13962a07dee5511a13eeae5f46ed0100a9f4b)
---
 pkgs/by-name/gi/gittuf/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gittuf/package.nix b/pkgs/by-name/gi/gittuf/package.nix
index f108db4750be..b20a034433b6 100644
--- a/pkgs/by-name/gi/gittuf/package.nix
+++ b/pkgs/by-name/gi/gittuf/package.nix
@@ -50,6 +50,9 @@ buildGoModule (finalAttrs: {
     homepage = "https://gittuf.dev";
     license = lib.licenses.asl20;
     mainProgram = "gittuf";
-    maintainers = with lib.maintainers; [ flandweber ];
+    maintainers = with lib.maintainers; [
+      flandweber
+      anish
+    ];
   };
 })
