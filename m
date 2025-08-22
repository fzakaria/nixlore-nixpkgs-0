From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-etcd: 0.5.0-unstable-2023-10-31 -> 0.4.5
Date: Fri, 22 Aug 2025 18:46:04 +0000
Message-ID: <435951.patch.5fc08741edcc@nixpkgs.nixlore.dev>
In-Reply-To: <435951@nixpkgs.nixlore.dev>
References: <435951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435951/commits/5fc08741edcc53c2c8130ca002c3a8a4cdd2bcf0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-etcd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-etcd/default.nix b/pkgs/development/python-modules/python-etcd/default.nix
index def0b49aecaa..933ddd78b9c5 100644
--- a/pkgs/development/python-modules/python-etcd/default.nix
+++ b/pkgs/development/python-modules/python-etcd/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage {
   pname = "python-etcd";
-  version = "0.5.0-unstable-2023-10-31";
+  version = "0.4.5";
   pyproject = true;
 
   src = fetchFromGitHub {
