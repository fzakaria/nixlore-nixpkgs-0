From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gn: 0-unstable-2026-08-14 -> 0-unstable-2026-10-23
Date: Fri, 09 Oct 2026 04:44:52 +0000
Message-ID: <571986.patch.23a06c04d2e4@nixpkgs.nixlore.dev>
In-Reply-To: <571986@nixpkgs.nixlore.dev>
References: <571986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571986/commits/23a06c04d2e4f0c0bc47e3f49350f0dae5fdf465
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gn/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
index 3cc315badcd7..5922a626c528 100644
--- a/pkgs/by-name/gn/gn/package.nix
+++ b/pkgs/by-name/gn/gn/package.nix
@@ -11,11 +11,11 @@
   version ?
     # This is a workaround for update-source-version to be able to update this
     let
-      _version = "0-unstable-2026-08-14";
+      _version = "0-unstable-2026-10-23";
     in
     _version,
-  rev ? "e8a8e0932a5e42a99e5896aa58e3b8290f4e5b8c",
-  hash ? "sha256-qvQ13Ws2tb4i2Hdu34kBHivYPAn8w06zjLdQgK4BIJg=",
+  rev ? "938087829fcbcc8fd87835ee301dd522c7637685",
+  hash ? "sha256-KF8o+xqqQOeATs30Ln6+FXS800IQcGawP3XCXy7xfw8=",
 }:
 
 stdenv.mkDerivation {
