From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.pydantic-core: use pytest-benchmark-stub
Date: Sat, 07 Nov 2026 03:07:27 +0000
Message-ID: <584255.patch.7ef38781bf2e@nixpkgs.nixlore.dev>
In-Reply-To: <584255@nixpkgs.nixlore.dev>
References: <584255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584255/commits/7ef38781bf2e92622ac95be310afa943e195a7b1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydantic-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic-core/default.nix b/pkgs/development/python-modules/pydantic-core/default.nix
index fdb5c4e29970..c35ac56f7142 100644
--- a/pkgs/development/python-modules/pydantic-core/default.nix
+++ b/pkgs/development/python-modules/pydantic-core/default.nix
@@ -7,7 +7,7 @@
   pytestCheckHook,
   hypothesis,
   inline-snapshot,
-  pytest-benchmark,
+  pytest-benchmark-stub,
   pytest-run-parallel,
   pytest-timeout,
   pytest-mock,
@@ -64,7 +64,7 @@ let
       inline-snapshot
       pytest-timeout
       dirty-equals
-      pytest-benchmark
+      pytest-benchmark-stub
       pytest-mock
       pytest-run-parallel
       typing-inspection
