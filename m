From: "Rine Amakawa" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mitmproxy: add Misaka13514 to maintainers
Date: Fri, 23 Oct 2026 02:08:41 +0000
Message-ID: <577623.patch.52032cdb9420@nixpkgs.nixlore.dev>
In-Reply-To: <577623@nixpkgs.nixlore.dev>
References: <577623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577623/commits/52032cdb9420d04d62d5ff593fdea0e9850247be
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mitmproxy/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
index 797bc68c1a46..de4750aad546 100644
--- a/pkgs/development/python-modules/mitmproxy/default.nix
+++ b/pkgs/development/python-modules/mitmproxy/default.nix
@@ -159,7 +159,10 @@ buildPythonPackage rec {
     homepage = "https://mitmproxy.org/";
     changelog = "https://github.com/mitmproxy/mitmproxy/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    maintainers = with lib.maintainers; [
+      SuperSandro2000
+      Misaka13514
+    ];
     mainProgram = "mitmproxy";
   };
 }
