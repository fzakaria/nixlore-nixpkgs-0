From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libdvdread: enable strictDeps
Date: Fri, 06 Nov 2026 17:45:21 +0000
Message-ID: <584107.patch.b8d2811ae5fa@nixpkgs.nixlore.dev>
In-Reply-To: <584107@nixpkgs.nixlore.dev>
References: <584107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584107/commits/b8d2811ae5fa21e5802af762372cdbf7bb0a7f5c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdvdread/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libdvdread/package.nix b/pkgs/by-name/li/libdvdread/package.nix
index 0dd1fc1f66d6..cbcade98ee36 100644
--- a/pkgs/by-name/li/libdvdread/package.nix
+++ b/pkgs/by-name/li/libdvdread/package.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ libdvdcss ];
 
+  strictDeps = true;
+
   mesonFlags = [
     (lib.mesonEnable "libdvdcss" true)
   ];
