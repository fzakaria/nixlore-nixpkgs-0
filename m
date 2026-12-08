From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfilezilla: 0.59.0 -> 0.60.0
Date: Tue, 08 Dec 2026 08:00:39 +0000
Message-ID: <599108.patch.fc5d7bff3f09@nixpkgs.nixlore.dev>
In-Reply-To: <599108@nixpkgs.nixlore.dev>
References: <599108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599108/commits/fc5d7bff3f09693c4c832290b7c7b793669b1240
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfilezilla/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libfilezilla/package.nix b/pkgs/by-name/li/libfilezilla/package.nix
index e80f1e2ed2fa..6bc3a438abef 100644
--- a/pkgs/by-name/li/libfilezilla/package.nix
+++ b/pkgs/by-name/li/libfilezilla/package.nix
@@ -15,14 +15,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libfilezilla";
-  version = "0.59.0";
+  version = "0.60.0";
   __structuredAttrs = true;
 
   src = fetchurl {
     # Upstream download link was made unstable on purpose
     # See https://trac.filezilla-project.org/ticket/13186
     url = "https://sources.archlinux.org/other/libfilezilla/libfilezilla-${finalAttrs.version}.tar.xz";
-    hash = "sha256-kLqFg/xt+Kt9/AaQXmwSqOmGQZD3WqlMJdHaiRRb/ak=";
+    hash = "sha256-s0zfZiFQ0Pq0JYEt+ujhPOR7YZafuW2hKboYwVgbWB4=";
   };
 
   nativeBuildInputs = [
