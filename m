From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yazi: support vfs config file
Date: Mon, 29 Dec 2025 12:30:43 +0000
Message-ID: <475027.patch.21c4219e2033@nixpkgs.nixlore.dev>
In-Reply-To: <475027@nixpkgs.nixlore.dev>
References: <475027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475027/commits/21c4219e2033730b26ca94293dd3f557af5d2e14
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/yazi.nix  | 1 +
 pkgs/by-name/ya/yazi/package.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/nixos/modules/programs/yazi.nix b/nixos/modules/programs/yazi.nix
index b6c7e3133bd7..b19b7abff758 100644
--- a/nixos/modules/programs/yazi.nix
+++ b/nixos/modules/programs/yazi.nix
@@ -14,6 +14,7 @@ let
     "yazi"
     "theme"
     "keymap"
+    "vfs"
   ];
 in
 {
diff --git a/pkgs/by-name/ya/yazi/package.nix b/pkgs/by-name/ya/yazi/package.nix
index 7248aa46f9f3..2b08089ee729 100644
--- a/pkgs/by-name/ya/yazi/package.nix
+++ b/pkgs/by-name/ya/yazi/package.nix
@@ -51,6 +51,7 @@ let
     "yazi"
     "theme"
     "keymap"
+    "vfs"
   ];
 
   configHome =
