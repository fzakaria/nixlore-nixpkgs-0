From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.beanstalkc: fix meta.homepage URL
Date: Sat, 06 Jun 2026 08:42:52 +0000
Message-ID: <528717.patch.78288812638c@nixpkgs.nixlore.dev>
In-Reply-To: <528717@nixpkgs.nixlore.dev>
References: <528717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528717/commits/78288812638cca3e3e5c621e0ae1b6fba158ee9d
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/beanstalkc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/beanstalkc/default.nix b/pkgs/development/python-modules/beanstalkc/default.nix
index 9c68c45cbb28..65e66ae844eb 100644
--- a/pkgs/development/python-modules/beanstalkc/default.nix
+++ b/pkgs/development/python-modules/beanstalkc/default.nix
@@ -29,6 +29,6 @@ buildPythonPackage (finalAttrs: {
     description = "Simple beanstalkd client library for Python";
     maintainers = with lib.maintainers; [ aanderse ];
     license = lib.licenses.asl20;
-    homepage = "https://github.com/earl/beanstalkc";
+    homepage = "https://github.com/bosondata/beanstalkc";
   };
 })
