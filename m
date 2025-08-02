From: "Haris" <haris@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] ansible-lint: add maintainer HarisDotParis
Date: Sat, 02 Aug 2025 15:15:07 +0000
Message-ID: <430402.patch.dd7bbf876c7a@nixpkgs.nixlore.dev>
In-Reply-To: <430402@nixpkgs.nixlore.dev>
References: <430402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430402/commits/dd7bbf876c7a9ea810e58d9c7d5590e0f7d490a9
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c8e94d293b7daa6a3c2ce694c0d58bbea8735329)
---
 pkgs/by-name/an/ansible-lint/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/ansible-lint/package.nix b/pkgs/by-name/an/ansible-lint/package.nix
index 9ce52babe8c8..b4c738b0f6e8 100644
--- a/pkgs/by-name/an/ansible-lint/package.nix
+++ b/pkgs/by-name/an/ansible-lint/package.nix
@@ -95,6 +95,9 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://github.com/ansible/ansible-lint";
     changelog = "https://github.com/ansible/ansible-lint/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ sengaya ];
+    maintainers = with lib.maintainers; [
+      sengaya
+      HarisDotParis
+    ];
   };
 }
