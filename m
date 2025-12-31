From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gerrit_3_12: init at 3.12.9
Date: Wed, 31 Dec 2025 23:30:18 +0000
Message-ID: <475734.patch.f39398d120d0@nixpkgs.nixlore.dev>
In-Reply-To: <475734@nixpkgs.nixlore.dev>
References: <475734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475734/commits/f39398d120d054a0b378f542950f06f09e9c9823
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/ge/gerrit/3_12.nix | 6 ++++++
 pkgs/top-level/all-packages.nix | 2 ++
 2 files changed, 8 insertions(+)
 create mode 100644 pkgs/by-name/ge/gerrit/3_12.nix

diff --git a/pkgs/by-name/ge/gerrit/3_12.nix b/pkgs/by-name/ge/gerrit/3_12.nix
new file mode 100644
index 000000000000..ba29a8965a1c
--- /dev/null
+++ b/pkgs/by-name/ge/gerrit/3_12.nix
@@ -0,0 +1,6 @@
+{ callPackage }:
+
+callPackage ./generic.nix {
+  version = "3.12.9";
+  hash = "sha256-iSMxBrJ+M3/I+X3dxBOUHmcEQ0VqLjq38mUJuII3hUY=";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 144423e86ea5..3129cce135fd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1078,6 +1078,8 @@ with pkgs;
 
   forgejo-lts = callPackage ../by-name/fo/forgejo/lts.nix { };
 
+  gerrit_3_12 = callPackage ../by-name/ge/gerrit/3_12.nix { };
+
   gerrit_3_14 = callPackage ../by-name/ge/gerrit/3_14.nix { };
 
   github-cli = gh;
