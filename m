From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gerrit_3_13: init at 3.13.8
Date: Wed, 31 Dec 2025 23:30:19 +0000
Message-ID: <475734.patch.711a0ca6ceab@nixpkgs.nixlore.dev>
In-Reply-To: <475734@nixpkgs.nixlore.dev>
References: <475734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475734/commits/711a0ca6ceab63e69233d7f79429d82d988ff191
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/ge/gerrit/3_13.nix | 6 ++++++
 pkgs/top-level/all-packages.nix | 2 ++
 2 files changed, 8 insertions(+)
 create mode 100644 pkgs/by-name/ge/gerrit/3_13.nix

diff --git a/pkgs/by-name/ge/gerrit/3_13.nix b/pkgs/by-name/ge/gerrit/3_13.nix
new file mode 100644
index 000000000000..05fc0e9f8b0d
--- /dev/null
+++ b/pkgs/by-name/ge/gerrit/3_13.nix
@@ -0,0 +1,6 @@
+{ callPackage }:
+
+callPackage ./generic.nix {
+  version = "3.13.8";
+  hash = "sha256-7/S+SuXItnBabW0e5h/n9tezhW5sV/Ix8CmEOdx9EYA=";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3129cce135fd..4e1b74ad0cdb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1080,6 +1080,8 @@ with pkgs;
 
   gerrit_3_12 = callPackage ../by-name/ge/gerrit/3_12.nix { };
 
+  gerrit_3_13 = callPackage ../by-name/ge/gerrit/3_13.nix { };
+
   gerrit_3_14 = callPackage ../by-name/ge/gerrit/3_14.nix { };
 
   github-cli = gh;
