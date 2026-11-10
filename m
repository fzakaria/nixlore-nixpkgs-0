From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] python3Packages.dj-stripe: remove defelo from maintainers
Date: Tue, 10 Nov 2026 16:46:12 +0000
Message-ID: <586244.patch.cf535cb8aa84@nixpkgs.nixlore.dev>
In-Reply-To: <586244@nixpkgs.nixlore.dev>
References: <586244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586244/commits/cf535cb8aa8490afd456e5fa077651d76ab7ab22
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dj-stripe/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dj-stripe/default.nix b/pkgs/development/python-modules/dj-stripe/default.nix
index ec8fed73a89e..86bb6c8e19d7 100644
--- a/pkgs/development/python-modules/dj-stripe/default.nix
+++ b/pkgs/development/python-modules/dj-stripe/default.nix
@@ -117,6 +117,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/dj-stripe/dj-stripe";
     changelog = "https://github.com/dj-stripe/dj-stripe/releases/tag/${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ defelo ];
+    maintainers = [ ];
   };
 }
