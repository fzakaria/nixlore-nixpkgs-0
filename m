From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] linden-hill: fix missing webfont output
Date: Mon, 04 May 2026 00:58:46 +0000
Message-ID: <516291.patch.2b7d7d44f07f@nixpkgs.nixlore.dev>
In-Reply-To: <516291@nixpkgs.nixlore.dev>
References: <516291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516291/commits/2b7d7d44f07f349f949270c32b6a53d9e62afce1
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linden-hill/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/linden-hill/package.nix b/pkgs/by-name/li/linden-hill/package.nix
index 658d755dedbd..94024487822a 100644
--- a/pkgs/by-name/li/linden-hill/package.nix
+++ b/pkgs/by-name/li/linden-hill/package.nix
@@ -9,6 +9,11 @@ stdenvNoCC.mkDerivation {
   pname = "linden-hill";
   version = "2011-05-25";
 
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
   src = fetchFromGitHub {
     owner = "theleagueof";
     repo = "linden-hill";
