From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libopenmpt: enable strictDeps
Date: Mon, 02 Nov 2026 11:39:28 +0000
Message-ID: <582198.patch.dff2619e01a5@nixpkgs.nixlore.dev>
In-Reply-To: <582198@nixpkgs.nixlore.dev>
References: <582198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582198/commits/dff2619e01a501f17156823b1ac4629154ac6ba9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libopenmpt/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libopenmpt/package.nix b/pkgs/by-name/li/libopenmpt/package.nix
index 3c8a02b43eeb..57ab45860a12 100644
--- a/pkgs/by-name/li/libopenmpt/package.nix
+++ b/pkgs/by-name/li/libopenmpt/package.nix
@@ -48,6 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
     libpulseaudio
   ];
 
+  strictDeps = true;
+
   configureFlags = [
     (lib.strings.withFeature usePulseAudio "pulseaudio")
   ];
