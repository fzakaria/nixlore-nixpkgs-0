From: "Siege" <15473103+Siegema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.storage3: fix typo
Date: Mon, 04 Aug 2025 01:31:48 +0000
Message-ID: <430804.patch.d4e4b7dd5147@nixpkgs.nixlore.dev>
In-Reply-To: <430804@nixpkgs.nixlore.dev>
References: <430804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430804/commits/d4e4b7dd51477a7b9bf517235df95c79dd87c8d8
X-GitHub-Login: Siegema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/storage3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/storage3/default.nix b/pkgs/development/python-modules/storage3/default.nix
index f022c39ccf80..e79a549831f7 100644
--- a/pkgs/development/python-modules/storage3/default.nix
+++ b/pkgs/development/python-modules/storage3/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage rec {
 
   build-system = [ poetry-core ];
 
-  pythonImportCheck = [ "storage3" ];
+  pythonImportsCheck = [ "storage3" ];
 
   # tests fail due to mock server not starting
 
