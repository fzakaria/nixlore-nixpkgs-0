From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bilibili-api-python: 17.4.1 -> 17.4.2
Date: Sat, 27 Jun 2026 18:01:30 +0000
Message-ID: <536084.patch.0b0017a060a3@nixpkgs.nixlore.dev>
In-Reply-To: <536084@nixpkgs.nixlore.dev>
References: <536084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536084/commits/0b0017a060a3da969ecccd1d334905a32ddc9e86
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bilibili-api-python/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bilibili-api-python/default.nix b/pkgs/development/python-modules/bilibili-api-python/default.nix
index e5560e774213..45c116e4becd 100644
--- a/pkgs/development/python-modules/bilibili-api-python/default.nix
+++ b/pkgs/development/python-modules/bilibili-api-python/default.nix
@@ -24,13 +24,13 @@
 
 buildPythonPackage rec {
   pname = "bilibili-api-python";
-  version = "17.4.1";
+  version = "17.4.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "bilibili_api_python";
     inherit version;
-    hash = "sha256-Ww8WRoz7s+6AHH18yXD5CCJS9nWMbYxIxdjaxCI1y2I=";
+    hash = "sha256-PsYuqkVwJ3mVfq9w+6DF/3yFgFSATLYFeA92/uOI69U=";
   };
 
   # The upstream uses requirements.txt, which overly strict version constraints.
