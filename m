From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] f weblate
Date: Wed, 18 Nov 2026 14:43:43 +0000
Message-ID: <589941.patch.9a1b4f23feff@nixpkgs.nixlore.dev>
In-Reply-To: <589941@nixpkgs.nixlore.dev>
References: <589941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589941/commits/9a1b4f23feff6e00138a723d0d67555573803aa7
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weblate/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index 98d1abc562bc..61c93787c177 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -349,9 +349,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "weblate/vcs/tests/test_apps.py::VCSChecksTest::test_builtin_required_commands"
     "weblate/vcs/tests/test_vcs.py::RepositoryTest::test_popen_retry_does_not_duplicate_command"
 
-    # djangosaml2idp2 is not packaged yet
-    "weblate/utils/tests/test_djangosaml2idp.py"
-
     # Some issue related to presumably misconfigured data directory. See #565921 for details.
     "weblate/fonts/tests/test_models.py::FontModelTest::test_cleanup"
 
