From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nbqa: Remove l0b0 as maintainer
Date: Sat, 24 Oct 2026 19:10:58 +0000
Message-ID: <578439.patch.2f9db26a860c@nixpkgs.nixlore.dev>
In-Reply-To: <578439@nixpkgs.nixlore.dev>
References: <578439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578439/commits/2f9db26a860c93e116f924ffc7ad58a73ece32ec
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nbqa/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nb/nbqa/package.nix b/pkgs/by-name/nb/nbqa/package.nix
index 7a1b855b0b72..fb9dcf48ccae 100644
--- a/pkgs/by-name/nb/nbqa/package.nix
+++ b/pkgs/by-name/nb/nbqa/package.nix
@@ -118,7 +118,7 @@ let
       changelog = "https://nbqa.readthedocs.io/en/latest/history.html";
       description = "Run ruff, isort, pyupgrade, mypy, pylint, flake8, black, blacken-docs, and more on Jupyter Notebooks";
       license = lib.licenses.mit;
-      maintainers = with lib.maintainers; [ l0b0 ];
+      maintainers = [ ];
       mainProgram = "nbqa";
     };
   };
