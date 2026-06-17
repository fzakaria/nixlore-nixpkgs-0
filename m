From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] python3Packages.pytest-cov-stub: align project name with pname
Date: Wed, 17 Jun 2026 20:51:19 +0000
Message-ID: <532778.patch.4752f9796258@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/4752f9796258eb1518231cf5d0bd31d999b075d7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-cov-stub/src/pyproject.toml           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytest-cov-stub/src/pyproject.toml b/pkgs/development/python-modules/pytest-cov-stub/src/pyproject.toml
index 1f356aa7f996..9c73b45061ad 100644
--- a/pkgs/development/python-modules/pytest-cov-stub/src/pyproject.toml
+++ b/pkgs/development/python-modules/pytest-cov-stub/src/pyproject.toml
@@ -3,7 +3,7 @@ requires = ["hatchling"]
 build-backend = "hatchling.build"
 
 [project]
-name = "pytest-cov-nixpkgs-stub"
+name = "pytest-cov-stub"
 version = "1.0.0"
 
 [tool.hatch.build.targets.wheel]
