From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mitmproxy: 12.2.3 -> 12.3.0
Date: Fri, 23 Oct 2026 13:05:09 +0000
Message-ID: <577851.patch.49300e2ea397@nixpkgs.nixlore.dev>
In-Reply-To: <577851@nixpkgs.nixlore.dev>
References: <577851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577851/commits/49300e2ea39786d3eb0cdc493aa48252bae37f5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mitmproxy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
index 52ce74308c43..fbec9e1268e6 100644
--- a/pkgs/development/python-modules/mitmproxy/default.nix
+++ b/pkgs/development/python-modules/mitmproxy/default.nix
@@ -39,14 +39,14 @@
 
 buildPythonPackage rec {
   pname = "mitmproxy";
-  version = "12.2.3";
+  version = "12.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mitmproxy";
     repo = "mitmproxy";
     tag = "v${version}";
-    hash = "sha256-YgM8GjWmWKxOZcahR3+9XO2Xyfu9v8rNgxKn/2oL35Y=";
+    hash = "sha256-jaXvXM87H3p4OIxAX5DlQzMjNmL8Jd/hpqOhQFp/4Hk=";
   };
 
   # pins many dependencies way to strict
