From: "Maksym Balatsko" <mbalatsko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/46] python3Packages.wikipedia-api: remove mbalatsko from maintainers
Date: Sat, 03 Jan 2026 17:47:07 +0000
Message-ID: <476658.patch.3398b44ad548@nixpkgs.nixlore.dev>
In-Reply-To: <476658@nixpkgs.nixlore.dev>
References: <476658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476658/commits/3398b44ad548a2a5f099fc25fa10c17efa80825e
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wikipedia-api/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/wikipedia-api/default.nix b/pkgs/development/python-modules/wikipedia-api/default.nix
index aaab51bd7871..67183f19e39d 100644
--- a/pkgs/development/python-modules/wikipedia-api/default.nix
+++ b/pkgs/development/python-modules/wikipedia-api/default.nix
@@ -32,6 +32,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/martin-majlis/Wikipedia-API";
     changelog = "https://github.com/martin-majlis/Wikipedia-API/blob/${src.tag}/CHANGES.rst";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ mbalatsko ];
+    maintainers = [ ];
   };
 }
