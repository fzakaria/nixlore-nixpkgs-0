From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] cooper: fix missing webfont output
Date: Mon, 04 May 2026 00:58:44 +0000
Message-ID: <516291.patch.aef71357a9f0@nixpkgs.nixlore.dev>
In-Reply-To: <516291@nixpkgs.nixlore.dev>
References: <516291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516291/commits/aef71357a9f0be3244c10135c3fd535d76bb4efe
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cooper/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/co/cooper/package.nix b/pkgs/by-name/co/cooper/package.nix
index 612072f08f83..fefbb01d7155 100644
--- a/pkgs/by-name/co/cooper/package.nix
+++ b/pkgs/by-name/co/cooper/package.nix
@@ -8,6 +8,11 @@ stdenvNoCC.mkDerivation {
   pname = "cooper";
   version = "1.01-unstable-2025-05-25";
 
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
   src = fetchFromGitHub {
     owner = "indestructible-type";
     repo = "Cooper";
