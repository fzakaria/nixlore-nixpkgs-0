From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codecov-cli: 11.2.6 -> 11.2.8
Date: Sun, 23 Aug 2026 21:17:35 +0000
Message-ID: <555858.patch.7d38fae1f259@nixpkgs.nixlore.dev>
In-Reply-To: <555858@nixpkgs.nixlore.dev>
References: <555858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555858/commits/7d38fae1f2591fd58fd6769bd2841b9f997b6177
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codecov-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/codecov-cli/package.nix b/pkgs/by-name/co/codecov-cli/package.nix
index f5043d0dc516..7afa152f329f 100644
--- a/pkgs/by-name/co/codecov-cli/package.nix
+++ b/pkgs/by-name/co/codecov-cli/package.nix
@@ -19,14 +19,14 @@ in
 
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
