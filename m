From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3-cycle-focus: fix version, enable structuredAttrs
Date: Tue, 08 Sep 2026 00:10:34 +0000
Message-ID: <561093.patch.0d7bdf15ca22@nixpkgs.nixlore.dev>
In-Reply-To: <561093@nixpkgs.nixlore.dev>
References: <561093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561093/commits/0d7bdf15ca22792b8ef5355c1c3aba86bfe3469f
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3-cycle-focus/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/i3/i3-cycle-focus/package.nix b/pkgs/by-name/i3/i3-cycle-focus/package.nix
index 8cbd41ceb1d1..6810e75299ec 100644
--- a/pkgs/by-name/i3/i3-cycle-focus/package.nix
+++ b/pkgs/by-name/i3/i3-cycle-focus/package.nix
@@ -6,7 +6,9 @@
 
 rustPlatform.buildRustPackage {
   pname = "i3-cycle-focus";
-  version = "unstable-2021-09-27";
+  version = "0-unstable-2021-09-27";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "TheDoctor314";
