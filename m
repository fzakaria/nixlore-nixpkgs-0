From: "Maksym Balatsko" <mbalatsko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/46] python3Packages.h5io: remove mbalatsko from maintainers
Date: Sat, 03 Jan 2026 17:46:35 +0000
Message-ID: <476658.patch.b5b048fa3421@nixpkgs.nixlore.dev>
In-Reply-To: <476658@nixpkgs.nixlore.dev>
References: <476658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476658/commits/b5b048fa3421ccd7e3bed0a3ce7dd957b367ce74
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/h5io/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/h5io/default.nix b/pkgs/development/python-modules/h5io/default.nix
index 0d5f24dd1382..39f6c827158c 100644
--- a/pkgs/development/python-modules/h5io/default.nix
+++ b/pkgs/development/python-modules/h5io/default.nix
@@ -55,6 +55,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/h5io/h5io";
     changelog = "https://github.com/h5io/h5io/releases/tag/h5io-${version}";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ mbalatsko ];
+    maintainers = [ ];
   };
 }
