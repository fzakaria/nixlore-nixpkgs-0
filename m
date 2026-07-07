From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-responses: 0.5.1 -> 0.6.0
Date: Tue, 07 Jul 2026 10:47:48 +0000
Message-ID: <539227.patch.9cfe766cf55d@nixpkgs.nixlore.dev>
In-Reply-To: <539227@nixpkgs.nixlore.dev>
References: <539227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539227/commits/9cfe766cf55da9f004d31532f2337b76886beee1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-responses/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-responses/default.nix b/pkgs/development/python-modules/pytest-responses/default.nix
index cef884d564a1..f5c7e733cd6e 100644
--- a/pkgs/development/python-modules/pytest-responses/default.nix
+++ b/pkgs/development/python-modules/pytest-responses/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pytest-responses";
-  version = "0.5.1";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "getsentry";
     repo = "pytest-responses";
     tag = version;
-    hash = "sha256-6QAiNWCJbo4rmaByrc8VNw39/eF3uqFOss3GJuCvpZg=";
+    hash = "sha256-sn11MX5nab6dDhgZkV/cy4yGnOhB2MyrC+l/RGKEU/8=";
   };
 
   build-system = [ setuptools ];
