From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.fastmcp: add amadejkastelic to maintainers
Date: Wed, 07 Jan 2026 10:05:02 +0000
Message-ID: <477688.patch.433e3033d88a@nixpkgs.nixlore.dev>
In-Reply-To: <477688@nixpkgs.nixlore.dev>
References: <477688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477688/commits/433e3033d88a8ed334e28398079e35d1546f0a0e
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastmcp/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
index 94e1a15e8c0d..81ea2dee8780 100644
--- a/pkgs/development/python-modules/fastmcp/default.nix
+++ b/pkgs/development/python-modules/fastmcp/default.nix
@@ -160,6 +160,9 @@ buildPythonPackage rec {
     changelog = "https://github.com/jlowin/fastmcp/releases/tag/${src.tag}";
     homepage = "https://github.com/jlowin/fastmcp";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
+    maintainers = with lib.maintainers; [
+      amadejkastelic
+      GaetanLepage
+    ];
   };
 }
