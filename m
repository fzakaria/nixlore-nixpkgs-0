From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/32] kdePackages.kio-extras-kf5: add `doc` output
Date: Fri, 05 Jun 2026 03:10:56 +0000
Message-ID: <528199.patch.ab2df1034d23@nixpkgs.nixlore.dev>
In-Reply-To: <528199@nixpkgs.nixlore.dev>
References: <528199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528199/commits/ab2df1034d237dc2c789e229ad084d10fd2b39b8
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/misc/kio-extras-kf5/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/kde/misc/kio-extras-kf5/default.nix b/pkgs/kde/misc/kio-extras-kf5/default.nix
index 9686c3fa5c44..a02e8a6ea5c7 100644
--- a/pkgs/kde/misc/kio-extras-kf5/default.nix
+++ b/pkgs/kde/misc/kio-extras-kf5/default.nix
@@ -27,6 +27,11 @@ stdenv.mkDerivation rec {
     hash = "sha256-qar1jzuALINBu6HOuVBU+RUFnqRH9Z/8e5M8ynGxKsk=";
   };
 
+  outputs = [
+    "out"
+    "doc"
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
