From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] blackout: fix missing webfont output
Date: Mon, 04 May 2026 00:58:42 +0000
Message-ID: <516291.patch.62265871b137@nixpkgs.nixlore.dev>
In-Reply-To: <516291@nixpkgs.nixlore.dev>
References: <516291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516291/commits/62265871b137df9fa2d21828ec29b09d651b3557
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blackout/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/bl/blackout/package.nix b/pkgs/by-name/bl/blackout/package.nix
index cc353081a0b1..02651463bb0e 100644
--- a/pkgs/by-name/bl/blackout/package.nix
+++ b/pkgs/by-name/bl/blackout/package.nix
@@ -9,6 +9,11 @@ stdenvNoCC.mkDerivation {
   pname = "blackout";
   version = "2014-07-29";
 
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
   src = fetchFromGitHub {
     owner = "theleagueof";
     repo = "blackout";
