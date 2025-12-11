From: "confus" <con-f-use@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] devpi-server: add confus as maintainer
Date: Thu, 11 Dec 2025 10:49:40 +0000
Message-ID: <469865.patch.09453239fbfe@nixpkgs.nixlore.dev>
In-Reply-To: <469865@nixpkgs.nixlore.dev>
References: <469865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469865/commits/09453239fbfebfe1891f71360576513e3d3fe38b
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/devpi-server/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/devpi-server/default.nix b/pkgs/development/tools/devpi-server/default.nix
index 1f64b5ad3961..6dedc62ce465 100644
--- a/pkgs/development/tools/devpi-server/default.nix
+++ b/pkgs/development/tools/devpi-server/default.nix
@@ -133,6 +133,9 @@ buildPythonApplication rec {
     description = "Github-style pypi index server and packaging meta tool";
     changelog = "https://github.com/devpi/devpi/blob/${src.rev}/server/CHANGELOG";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ makefu ];
+    maintainers = with lib.maintainers; [
+      confus
+      makefu
+    ];
   };
 }
