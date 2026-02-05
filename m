From: "Johan Thomsen" <write@ownrisk.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubevirt: add johanot as maintainer
Date: Thu, 05 Feb 2026 11:22:26 +0000
Message-ID: <487203.patch.47d94a3e8bc4@nixpkgs.nixlore.dev>
In-Reply-To: <487203@nixpkgs.nixlore.dev>
References: <487203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487203/commits/47d94a3e8bc4e73c8a0542a2e81b424619d307f8
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubevirt/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ku/kubevirt/package.nix b/pkgs/by-name/ku/kubevirt/package.nix
index c72c179dba66..c07e6c2dbbb8 100644
--- a/pkgs/by-name/ku/kubevirt/package.nix
+++ b/pkgs/by-name/ku/kubevirt/package.nix
@@ -50,7 +50,10 @@ buildGoModule rec {
     description = "Client tool to use advanced features such as console access";
     homepage = "https://kubevirt.io/";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ haslersn ];
+    maintainers = with lib.maintainers; [
+      haslersn
+      johanot
+    ];
     mainProgram = "virtctl";
   };
 }
