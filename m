From: "Theo Paris" <theo@theoparis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] teams/redox: init
Date: Tue, 30 Dec 2025 05:48:37 +0000
Message-ID: <475235.patch.7cb0c8ba58c1@nixpkgs.nixlore.dev>
In-Reply-To: <475235@nixpkgs.nixlore.dev>
References: <475235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475235/commits/7cb0c8ba58c1318b3b207774ceb721149195cf96
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Theo Paris <theo@theoparis.com>
Change-Id: I5afca3e107a80ac32ec42a92cb4d2c386a6a6964
---
 maintainers/team-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 4baa2c4a5c53..072d23ac9de2 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -700,6 +700,15 @@ with lib.maintainers;
     github = "redis";
   };
 
+  redox = {
+    members = [
+      eveeifyeve
+      ericson2314
+    ];
+    scope = "Maintains the redox package set";
+    shortName = "Redox";
+  };
+
   rocm = {
     github = "rocm";
   };
