From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemdgenie: 0.99.0-unstable-2026-06-04 -> 0.99.0-unstable-2026-07-03
Date: Sat, 27 Jun 2026 10:20:06 +0000
Message-ID: <535976.patch.5ee0f05d6f0d@nixpkgs.nixlore.dev>
In-Reply-To: <535976@nixpkgs.nixlore.dev>
References: <535976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535976/commits/5ee0f05d6f0dbd317b2377439e7e2535fd64ddd5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/systemdgenie/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/systemdgenie/package.nix b/pkgs/by-name/sy/systemdgenie/package.nix
index 131854eaa09c..35fa333eb6c3 100644
--- a/pkgs/by-name/sy/systemdgenie/package.nix
+++ b/pkgs/by-name/sy/systemdgenie/package.nix
@@ -10,14 +10,14 @@
 
 stdenv.mkDerivation {
   pname = "systemdgenie";
-  version = "0.99.0-unstable-2026-06-04";
+  version = "0.99.0-unstable-2026-07-03";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     repo = "SystemdGenie";
     owner = "system";
-    rev = "4c83c2d0babdc4168b07a90a5ed0accd6c8f9e9c";
-    hash = "sha256-quaJRTF2ERw0hDNViphnPHrlbz98MHW9KX7hD6Apfwo=";
+    rev = "5e30259b7a234291bb0e337c7c9e5b4892304c99";
+    hash = "sha256-C6CwoHYqc3GS5xvIJA+Jv2cbe7iw7vqdxwh9Sh67ucw=";
   };
 
   strictDeps = true;
