From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.holidays: 0.100 -> 0.101
Date: Tue, 28 Jul 2026 13:14:16 +0000
Message-ID: <546686.patch.d94239d56bbc@nixpkgs.nixlore.dev>
In-Reply-To: <546686@nixpkgs.nixlore.dev>
References: <546686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546686/commits/d94239d56bbcf98e0407144bd06f540020a85bcc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/holidays/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/holidays/default.nix b/pkgs/development/python-modules/holidays/default.nix
index 9ea840e1a4f5..11eb92bc76ad 100644
--- a/pkgs/development/python-modules/holidays/default.nix
+++ b/pkgs/development/python-modules/holidays/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "holidays";
-  version = "0.100";
+  version = "0.101";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vacanza";
     repo = "python-holidays";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PY2N/UysRcz8AWQQ8cA4WlY0jVV6mpxhzVE65uLuWPg=";
+    hash = "sha256-QptU47swuqlcYwW+g+arF9nfBvCBaxvP+9i1vGMPmV8=";
   };
 
   build-system = [
