From: "Alexis Simon" <alxsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] remove maintainer: alxsimon
Date: Tue, 19 Aug 2025 08:10:41 +0000
Message-ID: <434934.patch.29c566ed36e2@nixpkgs.nixlore.dev>
In-Reply-To: <434934@nixpkgs.nixlore.dev>
References: <434934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434934/commits/29c566ed36e250135a3c359f7541aa148a38a18e
X-GitHub-Login: alxsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyslim/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyslim/default.nix b/pkgs/development/python-modules/pyslim/default.nix
index 4d26124cdafb..ae0755440694 100644
--- a/pkgs/development/python-modules/pyslim/default.nix
+++ b/pkgs/development/python-modules/pyslim/default.nix
@@ -37,6 +37,6 @@ buildPythonPackage rec {
     description = "Tools for dealing with tree sequences coming to and from SLiM";
     homepage = "https://github.com/tskit-dev/pyslim";
     license = licenses.mit;
-    maintainers = with maintainers; [ alxsimon ];
+    maintainers = with maintainers; [ ];
   };
 }
