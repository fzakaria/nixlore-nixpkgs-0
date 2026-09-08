From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3-auto-layout: fix version, enable structuredAttrs
Date: Tue, 08 Sep 2026 00:06:51 +0000
Message-ID: <561092.patch.7031fb779767@nixpkgs.nixlore.dev>
In-Reply-To: <561092@nixpkgs.nixlore.dev>
References: <561092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561092/commits/7031fb7797676011678ebfb896455f84a08a110b
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3-auto-layout/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/i3/i3-auto-layout/package.nix b/pkgs/by-name/i3/i3-auto-layout/package.nix
index 754b502d8372..40d79f781f48 100644
--- a/pkgs/by-name/i3/i3-auto-layout/package.nix
+++ b/pkgs/by-name/i3/i3-auto-layout/package.nix
@@ -6,7 +6,9 @@
 
 rustPlatform.buildRustPackage {
   pname = "i3-auto-layout";
-  version = "unstable-2022-05-29";
+  version = "0.2-unstable-2022-03-29";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "chmln";
