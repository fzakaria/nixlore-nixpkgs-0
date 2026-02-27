From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] devpi-client: add packaging-legacy for tests
Date: Fri, 27 Feb 2026 19:15:43 +0000
Message-ID: <494912.patch.262e67f9fcfc@nixpkgs.nixlore.dev>
In-Reply-To: <494912@nixpkgs.nixlore.dev>
References: <494912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494912/commits/262e67f9fcfcd8b9720f8400a6d5fc4d7b9c580a
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devpi-client/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/de/devpi-client/package.nix b/pkgs/by-name/de/devpi-client/package.nix
index 109d2213eafe..f28848a11253 100644
--- a/pkgs/by-name/de/devpi-client/package.nix
+++ b/pkgs/by-name/de/devpi-client/package.nix
@@ -43,6 +43,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   ++ (with python3.pkgs; [
     mercurial
     mock
+    packaging-legacy
     pypitoken
     pytestCheckHook
     sphinx
