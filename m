From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyatspi: add gnome team
Date: Sun, 02 Aug 2026 12:02:20 +0000
Message-ID: <548399.patch.0514d747e09f@nixpkgs.nixlore.dev>
In-Reply-To: <548399@nixpkgs.nixlore.dev>
References: <548399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548399/commits/0514d747e09faad971f7a62a735ed9776bf33cda
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyatspi/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pyatspi/default.nix b/pkgs/development/python-modules/pyatspi/default.nix
index 76769be723f7..09a710fc23fd 100644
--- a/pkgs/development/python-modules/pyatspi/default.nix
+++ b/pkgs/development/python-modules/pyatspi/default.nix
@@ -48,6 +48,7 @@ buildPythonPackage rec {
     homepage = "https://gitlab.gnome.org/GNOME/pyatspi2";
     license = lib.licenses.lgpl2Only;
     maintainers = with lib.maintainers; [ jtojnar ];
+    teams = [ lib.teams.gnome ];
     platforms = with lib.platforms; unix;
   };
 }
