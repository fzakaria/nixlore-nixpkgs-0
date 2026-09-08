From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3-layout-manager: fix version; enable strictDeps, structuredAttrs
Date: Tue, 08 Sep 2026 00:14:02 +0000
Message-ID: <561094.patch.4ec503d856d3@nixpkgs.nixlore.dev>
In-Reply-To: <561094@nixpkgs.nixlore.dev>
References: <561094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561094/commits/4ec503d856d3c58bdc480970e0bbbef49e095bce
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3-layout-manager/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/i3/i3-layout-manager/package.nix b/pkgs/by-name/i3/i3-layout-manager/package.nix
index 09ada08d335e..c2ca84e7fd36 100644
--- a/pkgs/by-name/i3/i3-layout-manager/package.nix
+++ b/pkgs/by-name/i3/i3-layout-manager/package.nix
@@ -28,7 +28,10 @@ in
 
 stdenv.mkDerivation {
   pname = "i3-layout-manager";
-  version = "unstable-2020-05-04";
+  version = "0-unstable-2020-05-03";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "klaxalk";
