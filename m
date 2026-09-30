From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] maintainers: add flyingcircus.io affiliation for leona
Date: Wed, 30 Sep 2026 16:57:11 +0000
Message-ID: <568731.patch.fc9fd30c25b5@nixpkgs.nixlore.dev>
In-Reply-To: <568731@nixpkgs.nixlore.dev>
References: <568731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568731/commits/fc9fd30c25b5033f53a3093e959475684127155f
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 380dd518e07c..af4a6c1ac414 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16318,6 +16318,11 @@
     github = "leona-ya";
     githubId = 11006031;
     name = "Leona Maroni";
+    affiliation."flyingcircus.io" = {
+      email = "lm@flyingcircus.io";
+      contactUnresponsive = "mailto:mail@flyingcircus.io";
+      fallbackMaintainers = [ self.osnyx ];
+    };
   };
   leonardoce = {
     email = "leonardo.cecchi@gmail.com";
