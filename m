From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codecov-cli: 11.2.6 -> 11.2.8
Date: Thu, 19 Mar 2026 10:04:14 +0000
Message-ID: <501274.patch.4373f3063dee@nixpkgs.nixlore.dev>
In-Reply-To: <501274@nixpkgs.nixlore.dev>
References: <501274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501274/commits/4373f3063deeb194f9d6eb990d9a4679cce78592
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codecov-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/codecov-cli/package.nix b/pkgs/by-name/co/codecov-cli/package.nix
index 676417a9ec6b..ab48dd83ced0 100644
--- a/pkgs/by-name/co/codecov-cli/package.nix
+++ b/pkgs/by-name/co/codecov-cli/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "codecov-cli";
-  version = "11.2.6";
+  version = "11.2.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "getsentry";
     repo = "prevent-cli";
     tag = "v${version}";
-    hash = "sha256-8KBemqwMqiio4pnftsBgnFj69Bgb5jQr5YlMegujPZY=";
+    hash = "sha256-1CVl8X05e0Fm7TCKlZtQk+o9i26O9KVdnlUIBYqa8IE=";
   };
 
   sourceRoot = "${src.name}/${pname}";
