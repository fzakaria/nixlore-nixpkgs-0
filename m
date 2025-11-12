From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aio-pika: 9.5.6 -> 9.5.8
Date: Wed, 12 Nov 2025 12:19:58 +0000
Message-ID: <460909.patch.1deb494ac3ac@nixpkgs.nixlore.dev>
In-Reply-To: <460909@nixpkgs.nixlore.dev>
References: <460909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460909/commits/1deb494ac3ac95722260d2223eaf476154c9a273
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aio-pika/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aio-pika/default.nix b/pkgs/development/python-modules/aio-pika/default.nix
index 17fbac0d4832..0491955d0463 100644
--- a/pkgs/development/python-modules/aio-pika/default.nix
+++ b/pkgs/development/python-modules/aio-pika/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "aio-pika";
-  version = "9.5.6";
+  version = "9.5.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mosquito";
     repo = "aio-pika";
     tag = version;
-    hash = "sha256-VpZgAAAt9d0NxSgTGnyBg5fu5GcT3Tg0qOieX7KqmyM=";
+    hash = "sha256-0jVxgU+r/d2n4YO5/YAZrZUWDCAlZldBshCGpcEV/sQ=";
   };
 
   build-system = [ poetry-core ];
