From: "Chemaclass" <chemaclass@outlook.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] phel: add Chemaclass as maintainer
Date: Wed, 28 Oct 2026 21:03:00 +0000
Message-ID: <580230.patch.97b04b8e6beb@nixpkgs.nixlore.dev>
In-Reply-To: <580230@nixpkgs.nixlore.dev>
References: <580230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580230/commits/97b04b8e6bebd6066bb998d857a5bbd326dea286
X-GitHub-Login: Chemaclass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phel/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ph/phel/package.nix b/pkgs/by-name/ph/phel/package.nix
index b6c1fe54d3c8..e571ec806236 100644
--- a/pkgs/by-name/ph/phel/package.nix
+++ b/pkgs/by-name/ph/phel/package.nix
@@ -27,6 +27,6 @@ php.buildComposerProject2 (finalAttrs: {
     homepage = "https://github.com/phel-lang/phel-lang";
     license = lib.licenses.mit;
     mainProgram = "phel";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ Chemaclass ];
   };
 })
