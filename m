From: "xaltsc" <hey+dev@xaltsc.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kalamine: adopt
Date: Fri, 10 Jul 2026 11:28:06 +0000
Message-ID: <540298.patch.133dae2a9eb9@nixpkgs.nixlore.dev>
In-Reply-To: <540298@nixpkgs.nixlore.dev>
References: <540298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540298/commits/133dae2a9eb9b131541daf7c83aa37a3d98ed96c
X-GitHub-Login: xaltsc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kalamine/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/kalamine/package.nix b/pkgs/by-name/ka/kalamine/package.nix
index fe95c6b5022e..faca12ca4c63 100644
--- a/pkgs/by-name/ka/kalamine/package.nix
+++ b/pkgs/by-name/ka/kalamine/package.nix
@@ -35,7 +35,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     description = "Keyboard Layout Maker";
     homepage = "https://github.com/OneDeadKey/kalamine/";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ xaltsc ];
     mainProgram = "kalamine";
   };
 })
