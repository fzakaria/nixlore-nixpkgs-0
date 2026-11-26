From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alsa-topology-conf: enable strictDeps, enable structuredAttrs
Date: Thu, 26 Nov 2026 11:12:40 +0000
Message-ID: <593570.patch.ab9394563ce2@nixpkgs.nixlore.dev>
In-Reply-To: <593570@nixpkgs.nixlore.dev>
References: <593570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593570/commits/ab9394563ce204d05e6c924d2bbe579cd91f12a4
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alsa-topology-conf/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/al/alsa-topology-conf/package.nix b/pkgs/by-name/al/alsa-topology-conf/package.nix
index e0ab9ef654f4..fb29f7378504 100644
--- a/pkgs/by-name/al/alsa-topology-conf/package.nix
+++ b/pkgs/by-name/al/alsa-topology-conf/package.nix
@@ -24,6 +24,9 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.alsa-project.org/";
     description = "ALSA topology configuration files";
