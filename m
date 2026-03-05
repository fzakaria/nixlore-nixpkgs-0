From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] mailpit: add phanirithvij as maintainer
Date: Thu, 05 Mar 2026 23:38:38 +0000
Message-ID: <497020.patch.5a8c4d785a0f@nixpkgs.nixlore.dev>
In-Reply-To: <497020@nixpkgs.nixlore.dev>
References: <497020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497020/commits/5a8c4d785a0f9a8d956a2af8b4657d77af90c68d
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit d648f4b35251e9004f4a937fffd1fb7dcc0bf00b)
---
 pkgs/by-name/ma/mailpit/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mailpit/package.nix b/pkgs/by-name/ma/mailpit/package.nix
index fe084a0f54b1..2f83a2a169dd 100644
--- a/pkgs/by-name/ma/mailpit/package.nix
+++ b/pkgs/by-name/ma/mailpit/package.nix
@@ -109,6 +109,9 @@ buildGoModule (finalAttrs: {
     homepage = "https://mailpit.axllent.org";
     license = lib.licenses.mit;
     mainProgram = "mailpit";
-    maintainers = with lib.maintainers; [ stephank ];
+    maintainers = with lib.maintainers; [
+      stephank
+      phanirithvij
+    ];
   };
 })
