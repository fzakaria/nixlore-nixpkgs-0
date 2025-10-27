From: "Beardhatcode" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nextcloud32.packages.apps.recognize: init at 10.0.4
Date: Mon, 27 Oct 2025 10:44:09 +0000
Message-ID: <456156.patch.fa349c7ca21b@nixpkgs.nixlore.dev>
In-Reply-To: <456156@nixpkgs.nixlore.dev>
References: <456156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456156/commits/fa349c7ca21b1fa4d10515acddc38b0f43c4ad05
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cd843a990c0f8f23c82475abede5c2e5fcbb2249)
---
 pkgs/servers/nextcloud/packages/apps/recognize.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
index ea9e4ad8415f..8d39636820b6 100644
--- a/pkgs/servers/nextcloud/packages/apps/recognize.nix
+++ b/pkgs/servers/nextcloud/packages/apps/recognize.nix
@@ -26,6 +26,11 @@ let
       appHash = "sha256-CAORqBdxNQ0x+xIVY2zI07jvsKHaa7eH0jpVuP0eSW4=";
       modelHash = "sha256-s8MQOLU490/Vr/U4GaGlbdrykOAQOKeWE5+tCzn6Dew=";
     };
+    "32" = {
+      version = "10.0.4";
+      appHash = "sha256-/RHnnvGJMcxe4EuceYc20xh3qkYy1ZzGsyvp0h03eLk=";
+      modelHash = "sha256-AJzVVdZrQs1US1JokW5VokL/uTsK7WiKmuZhw7WeRnU=";
+    };
   };
   currentVersionInfo =
     latestVersionForNc.${ncVersion}
