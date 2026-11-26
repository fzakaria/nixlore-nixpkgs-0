From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pulseaudio: enable structuredAttrs
Date: Thu, 26 Nov 2026 11:41:30 +0000
Message-ID: <593585.patch.78f62d0765e1@nixpkgs.nixlore.dev>
In-Reply-To: <593585@nixpkgs.nixlore.dev>
References: <593585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593585/commits/78f62d0765e1edc9a106699e7a1d0c321918f836
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulseaudio/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pu/pulseaudio/package.nix b/pkgs/by-name/pu/pulseaudio/package.nix
index 43d047cbdf70..54e430bf5900 100644
--- a/pkgs/by-name/pu/pulseaudio/package.nix
+++ b/pkgs/by-name/pu/pulseaudio/package.nix
@@ -287,6 +287,8 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (nixosTests) pulseaudio pulseaudio-tcp;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Sound server for POSIX and Win32 systems";
     homepage = "http://www.pulseaudio.org/";
