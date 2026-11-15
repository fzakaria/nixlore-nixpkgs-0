From: "ThePhoenix" <ThePhoenix@output.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libfilezilla: 0.58.0 -> 0.59.0
Date: Sun, 15 Nov 2026 14:37:58 +0000
Message-ID: <588614.patch.552055256708@nixpkgs.nixlore.dev>
In-Reply-To: <588614@nixpkgs.nixlore.dev>
References: <588614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588614/commits/5520552567088dce68cb823b85076be4501ee09f
X-GitHub-Login: ThePhoenix44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfilezilla/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libfilezilla/package.nix b/pkgs/by-name/li/libfilezilla/package.nix
index e198fdb46432..e80f1e2ed2fa 100644
--- a/pkgs/by-name/li/libfilezilla/package.nix
+++ b/pkgs/by-name/li/libfilezilla/package.nix
@@ -15,14 +15,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libfilezilla";
-  version = "0.58.0";
+  version = "0.59.0";
   __structuredAttrs = true;
 
   src = fetchurl {
     # Upstream download link was made unstable on purpose
     # See https://trac.filezilla-project.org/ticket/13186
     url = "https://sources.archlinux.org/other/libfilezilla/libfilezilla-${finalAttrs.version}.tar.xz";
-    hash = "sha256-J216cgr1Opdn3kiCvZkplsVDCwsTvgWRO9emQAUtbs4=";
+    hash = "sha256-kLqFg/xt+Kt9/AaQXmwSqOmGQZD3WqlMJdHaiRRb/ak=";
   };
 
   nativeBuildInputs = [
