From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible-navigator: add ilkecan to maintainers
Date: Sat, 28 Feb 2026 10:02:38 +0000
Message-ID: <495145.patch.6cac2927072b@nixpkgs.nixlore.dev>
In-Reply-To: <495145@nixpkgs.nixlore.dev>
References: <495145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495145/commits/6cac2927072bed5f5bcd49ba1ae15f98891f4bb3
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansible-navigator/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/ansible-navigator/package.nix b/pkgs/by-name/an/ansible-navigator/package.nix
index bf69dc2a68a9..e6249749be54 100644
--- a/pkgs/by-name/an/ansible-navigator/package.nix
+++ b/pkgs/by-name/an/ansible-navigator/package.nix
@@ -44,6 +44,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://ansible.readthedocs.io/projects/navigator/";
     changelog = "https://github.com/ansible/ansible-navigator/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ melkor333 ];
+    maintainers = with lib.maintainers; [
+      melkor333
+      ilkecan
+    ];
   };
 })
