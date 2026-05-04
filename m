From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] atkinson-hyperlegible-next: fix missing webfont output
Date: Mon, 04 May 2026 00:58:38 +0000
Message-ID: <516291.patch.4ba923802bbe@nixpkgs.nixlore.dev>
In-Reply-To: <516291@nixpkgs.nixlore.dev>
References: <516291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516291/commits/4ba923802bbebeb663aec0d76c4c38de84d8f6cb
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atkinson-hyperlegible-next/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/at/atkinson-hyperlegible-next/package.nix b/pkgs/by-name/at/atkinson-hyperlegible-next/package.nix
index 008735231ebc..f1fd44c17506 100644
--- a/pkgs/by-name/at/atkinson-hyperlegible-next/package.nix
+++ b/pkgs/by-name/at/atkinson-hyperlegible-next/package.nix
@@ -9,6 +9,11 @@ stdenvNoCC.mkDerivation {
   pname = "atkinson-hyperlegible-next";
   version = "2.001-unstable-2025-02-21";
 
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
   src = fetchFromGitHub {
     owner = "googlefonts";
     repo = "atkinson-hyperlegible-next";
