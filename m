From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.async-cache: 1.1.1 -> 2.0.3
Date: Sun, 25 Jan 2026 21:27:06 +0000
Message-ID: <483766.patch.67e78843a9da@nixpkgs.nixlore.dev>
In-Reply-To: <483766@nixpkgs.nixlore.dev>
References: <483766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483766/commits/67e78843a9daa0ff20dd8bf7153cd0849213a6b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/async-cache/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/async-cache/default.nix b/pkgs/development/python-modules/async-cache/default.nix
index b6cdfbf3edc7..fa3da39cde2e 100644
--- a/pkgs/development/python-modules/async-cache/default.nix
+++ b/pkgs/development/python-modules/async-cache/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage {
   pname = "async-cache";
-  version = "1.1.1";
+  version = "2.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
