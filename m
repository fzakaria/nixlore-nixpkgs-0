From: "Beardhatcode" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nextcloud32.packages.apps.recognize: init at 10.0.4
Date: Sat, 27 Sep 2025 12:44:21 +0000
Message-ID: <446632.patch.cd843a990c0f@nixpkgs.nixlore.dev>
In-Reply-To: <446632@nixpkgs.nixlore.dev>
References: <446632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446632/commits/cd843a990c0f8f23c82475abede5c2e5fcbb2249
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/packages/apps/recognize.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
index 0faecd1c0f50..ae5921f8d6a6 100644
--- a/pkgs/servers/nextcloud/packages/apps/recognize.nix
+++ b/pkgs/servers/nextcloud/packages/apps/recognize.nix
@@ -21,6 +21,11 @@ let
       appHash = "sha256-G7SDE72tszifozfT3vNxHW6WmMqQKhrSayQVANQaMbs=";
       modelHash = "sha256-dB4ot/65xisR700kUXg3+Y+SkrpQO4mWrFfp+En0QEE=";
     };
+    "32" = {
+      version = "10.0.4";
+      appHash = "sha256-/RHnnvGJMcxe4EuceYc20xh3qkYy1ZzGsyvp0h03eLk=";
+      modelHash = "sha256-AJzVVdZrQs1US1JokW5VokL/uTsK7WiKmuZhw7WeRnU=";
+    };
   };
   currentVersionInfo =
     latestVersionForNc.${ncVersion}
