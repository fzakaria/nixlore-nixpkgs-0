From: "Kait" <39479354+katrinafyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix testPackagesFromDirectoryNestedScopes
Date: Mon, 18 May 2026 11:01:12 +0000
Message-ID: <521535.patch.d2757db32c69@nixpkgs.nixlore.dev>
In-Reply-To: <521535@nixpkgs.nixlore.dev>
References: <521535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521535/commits/d2757db32c69037cad8bbf17eec56551da33afb1
X-GitHub-Login: katrinafyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index e2872dcafce9..b534016d8031 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -4804,6 +4804,7 @@ runTests {
             !lib.elem name [
               "callPackage"
               "newScope"
+              "prevScope"
               "overrideScope"
               "packages"
             ]
