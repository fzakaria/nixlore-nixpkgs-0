From: "darksun0031" <95948654+Boom-Hacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] Update common.nix
Date: Sat, 06 Sep 2025 09:14:44 +0000
Message-ID: <440630.patch.8b977b80a8c6@nixpkgs.nixlore.dev>
In-Reply-To: <440630@nixpkgs.nixlore.dev>
References: <440630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440630/commits/8b977b80a8c63c94049d0c29f9b8efe0dde7afe7
X-GitHub-Login: Boom-Hacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/android-studio-for-platform/common.nix             | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/android-studio-for-platform/common.nix b/pkgs/applications/editors/android-studio-for-platform/common.nix
index ac0966f53f4e..56b5e5775e13 100644
--- a/pkgs/applications/editors/android-studio-for-platform/common.nix
+++ b/pkgs/applications/editors/android-studio-for-platform/common.nix
@@ -125,6 +125,8 @@ let
 
             # For Soong sync
             e2fsprogs
+
+            ccache
           ]
         }"
     '';
@@ -154,6 +156,7 @@ let
       zlib
       ncurses5
       ncurses5.dev
+      ccache
     ];
     profile = ''
       export ALLOW_NINJA_ENV=true
