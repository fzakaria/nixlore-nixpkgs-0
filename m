From: "darksun0031" <95948654+Boom-Hacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] Update my asfp
Date: Sat, 06 Sep 2025 09:14:43 +0000
Message-ID: <440630.patch.0dee7d9a208b@nixpkgs.nixlore.dev>
In-Reply-To: <440630@nixpkgs.nixlore.dev>
References: <440630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440630/commits/0dee7d9a208bb860a669508558a79afbcd99cc8b
X-GitHub-Login: Boom-Hacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/android-studio-for-platform/common.nix             | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/android-studio-for-platform/common.nix b/pkgs/applications/editors/android-studio-for-platform/common.nix
index a172d983e3af..ac0966f53f4e 100644
--- a/pkgs/applications/editors/android-studio-for-platform/common.nix
+++ b/pkgs/applications/editors/android-studio-for-platform/common.nix
@@ -10,6 +10,7 @@
   android-tools,
   bash,
   buildFHSEnv,
+  ccache,
   coreutils,
   dpkg,
   e2fsprogs,
@@ -100,6 +101,8 @@ let
             unzip
             zip
             e2fsprogs
+
+            ccache
           ]
         }" \
         --prefix LD_LIBRARY_PATH : "${
