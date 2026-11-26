From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] chirpstack-udp-forwarder: remove unused function arg
Date: Thu, 26 Nov 2026 15:57:27 +0000
Message-ID: <593702.patch.55dbf47640e4@nixpkgs.nixlore.dev>
In-Reply-To: <593702@nixpkgs.nixlore.dev>
References: <593702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593702/commits/55dbf47640e4036cb54c1c1570b4703835dd1ad8
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirpstack-udp-forwarder/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ch/chirpstack-udp-forwarder/package.nix b/pkgs/by-name/ch/chirpstack-udp-forwarder/package.nix
index 42cada6d4fdc..ebbab5ed8113 100644
--- a/pkgs/by-name/ch/chirpstack-udp-forwarder/package.nix
+++ b/pkgs/by-name/ch/chirpstack-udp-forwarder/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   rustPlatform,
   fetchFromGitHub,
   nix-update-script,
