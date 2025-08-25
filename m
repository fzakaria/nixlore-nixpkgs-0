From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lunarcalendar: 0.0.9 -> 0.0.8
Date: Mon, 25 Aug 2025 12:01:39 +0000
Message-ID: <436756.patch.ee0ef744944e@nixpkgs.nixlore.dev>
In-Reply-To: <436756@nixpkgs.nixlore.dev>
References: <436756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436756/commits/ee0ef744944eff0184708830501e917ad9b21cf0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lunarcalendar/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/lunarcalendar/default.nix b/pkgs/development/python-modules/lunarcalendar/default.nix
index 2ad174355995..5183226d5187 100644
--- a/pkgs/development/python-modules/lunarcalendar/default.nix
+++ b/pkgs/development/python-modules/lunarcalendar/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage {
   pname = "lunarcalendar";
-  version = "0.0.9";
+  version = "0.0.8";
   format = "setuptools";
 
   src = fetchFromGitHub {
