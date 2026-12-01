From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/87] nerva: 1.84.6 -> 1.90.1
Date: Tue, 01 Dec 2026 15:28:45 +0000
Message-ID: <596149.patch.9bcd750bb5c4@nixpkgs.nixlore.dev>
In-Reply-To: <596149@nixpkgs.nixlore.dev>
References: <596149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596149/commits/9bcd750bb5c42c2fde2a008cbf80a74d29afa637
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/praetorian-inc/nerva/compare/v1.84.6...v1.90.1

Changelog: https://github.com/praetorian-inc/nerva/blob/v1.90.1/CHANGELOG.md
---
 pkgs/by-name/ne/nerva/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nerva/package.nix b/pkgs/by-name/ne/nerva/package.nix
index e7b86c2fabb1..e3280e431549 100644
--- a/pkgs/by-name/ne/nerva/package.nix
+++ b/pkgs/by-name/ne/nerva/package.nix
@@ -6,16 +6,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "nerva";
-  version = "1.84.6";
+  version = "1.90.1";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "nerva";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IzxYEqdIraQfKhjWZBEcs9NOKiXqk3Sd8hYIxs9abIQ=";
+    hash = "sha256-Sl9CWdUzwRUAxAUNJsonsSdhCYto0keABuN/k0pH7y8=";
   };
 
-  vendorHash = "sha256-Fjxs+JKq9Lv9wBQEjvSlEw9cpgm/Ye1l4iqdjRa8+X8=";
+  vendorHash = "sha256-WZ3WVvxO0FJ3/VfH5jibgQZX1ktTs6K8O49A9WkjQ28=";
 
   ldflags = [
     "-s"
