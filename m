From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libdrm: enable structuredAttrs
Date: Tue, 20 Oct 2026 11:22:01 +0000
Message-ID: <576355.patch.380672606f10@nixpkgs.nixlore.dev>
In-Reply-To: <576355@nixpkgs.nixlore.dev>
References: <576355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576355/commits/380672606f10f49e466a3e6d523fa086df8ca3ca
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdrm/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libdrm/package.nix b/pkgs/by-name/li/libdrm/package.nix
index 7e0b8d177df9..1694ed47d7c0 100644
--- a/pkgs/by-name/li/libdrm/package.nix
+++ b/pkgs/by-name/li/libdrm/package.nix
@@ -53,6 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
     "-Detnaviv=disabled"
   ];
 
+  __structuredAttrs = true;
+
   passthru = {
     updateScript = gitUpdater {
       url = "https://gitlab.freedesktop.org/mesa/drm.git";
