From: "EKHH" <90589480+ekhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add ekhh
Date: Sat, 07 Nov 2026 09:21:33 +0000
Message-ID: <584346.patch.6c0fde5de74d@nixpkgs.nixlore.dev>
In-Reply-To: <584346@nixpkgs.nixlore.dev>
References: <584346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584346/commits/6c0fde5de74db12774c4eb7ee99c924a31ad1c41
X-GitHub-Login: ekhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         | 5 +++++
 pkgs/by-name/hy/hyphen/dictionaries.nix | 5 ++++-
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 75574e32ca63..e1dc4010b1a0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8410,6 +8410,11 @@
     name = "Edvin Källström";
     githubId = 84442052;
   };
+  ekhh = {
+    name = "EKHH";
+    github = "ekhh";
+    githubId = 90589480;
+  };
   ekimber = {
     email = "ekimber@protonmail.com";
     github = "ekimber";
diff --git a/pkgs/by-name/hy/hyphen/dictionaries.nix b/pkgs/by-name/hy/hyphen/dictionaries.nix
index 762b70d55974..333c58404877 100644
--- a/pkgs/by-name/hy/hyphen/dictionaries.nix
+++ b/pkgs/by-name/hy/hyphen/dictionaries.nix
@@ -32,7 +32,10 @@ let
         description = "Hyphen dictionary for ${shortDescription} from LibreOffice";
         homepage = "https://wiki.documentfoundation.org/Development/Dictionaries";
         license = lib.licenses.mpl20;
-        maintainers = with lib.maintainers; [ theCapypara ];
+        maintainers = with lib.maintainers; [
+          theCapypara
+          ekhh
+        ];
         platforms = lib.platforms.all;
       };
       dontBuild = true;
