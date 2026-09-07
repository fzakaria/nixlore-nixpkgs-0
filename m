From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.redis-om: relax more-itertools, redis
Date: Mon, 07 Sep 2026 18:48:08 +0000
Message-ID: <560986.patch.5d9d67cc8291@nixpkgs.nixlore.dev>
In-Reply-To: <560986@nixpkgs.nixlore.dev>
References: <560986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560986/commits/5d9d67cc82917aadc4d36261ebdc3057b1534a39
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/redis-om/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/redis-om/default.nix b/pkgs/development/python-modules/redis-om/default.nix
index b02d77f80ab9..70c1d2d5334e 100644
--- a/pkgs/development/python-modules/redis-om/default.nix
+++ b/pkgs/development/python-modules/redis-om/default.nix
@@ -32,6 +32,11 @@ buildPythonPackage rec {
     hash = "sha256-qjGrhEINW9p2Rd3O5WI4QKYcj8tn/FI3pjnhI1k3mmc=";
   };
 
+  pythonRelaxDeps = [
+    "more-itertools"
+    "redis"
+  ];
+
   build-system = [
     hatchling
     unasync
