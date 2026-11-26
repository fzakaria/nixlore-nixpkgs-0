From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] chirpstack-mqtt-forwarder: remove unused function arg
Date: Thu, 26 Nov 2026 15:52:20 +0000
Message-ID: <593699.patch.d063ca452fe2@nixpkgs.nixlore.dev>
In-Reply-To: <593699@nixpkgs.nixlore.dev>
References: <593699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593699/commits/d063ca452fe2db9e269b3b93b3356ec712afb8d8
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirpstack-mqtt-forwarder/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ch/chirpstack-mqtt-forwarder/package.nix b/pkgs/by-name/ch/chirpstack-mqtt-forwarder/package.nix
index 794f67ce60a1..faf0f27f5c30 100644
--- a/pkgs/by-name/ch/chirpstack-mqtt-forwarder/package.nix
+++ b/pkgs/by-name/ch/chirpstack-mqtt-forwarder/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   rustPlatform,
   fetchFromGitHub,
   nix-update-script,
