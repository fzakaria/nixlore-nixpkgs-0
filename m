From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/jenkins: Add Felix Singer as a maintainer
Date: Sat, 13 Dec 2025 00:19:45 +0000
Message-ID: <470304.patch.41e840b21797@nixpkgs.nixlore.dev>
In-Reply-To: <470304@nixpkgs.nixlore.dev>
References: <470304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470304/commits/41e840b21797f4d1ecd97d8dcf1d095ee71ce10d
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
(cherry picked from commit 5964ba5d9f10dc47e9f30ebcfc981fda34acd26d)
---
 .../services/continuous-integration/jenkins/default.nix       | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/continuous-integration/jenkins/default.nix b/nixos/modules/services/continuous-integration/jenkins/default.nix
index 8ec7c972436b..12ba4e342985 100644
--- a/nixos/modules/services/continuous-integration/jenkins/default.nix
+++ b/nixos/modules/services/continuous-integration/jenkins/default.nix
@@ -290,4 +290,8 @@ in
       };
     };
   };
+
+  meta.maintainers = with lib.maintainers; [
+    felixsinger
+  ];
 }
