From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpisp: enable strictDeps, enable structuredAttrs
Date: Tue, 10 Nov 2026 15:41:28 +0000
Message-ID: <586191.patch.453f73a3a54a@nixpkgs.nixlore.dev>
In-Reply-To: <586191@nixpkgs.nixlore.dev>
References: <586191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586191/commits/453f73a3a54a4a8a8d3758bf947b4790fc8dc57b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpisp/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libpisp/package.nix b/pkgs/by-name/li/libpisp/package.nix
index 01f247bf2650..c2bfc9d94140 100644
--- a/pkgs/by-name/li/libpisp/package.nix
+++ b/pkgs/by-name/li/libpisp/package.nix
@@ -30,6 +30,9 @@ stdenv.mkDerivation (finalAttrs: {
     nlohmann_json
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/raspberrypi/libpisp";
     description = "Helper library to generate run-time configuration for the Raspberry Pi ISP (PiSP), consisting of the Frontend and Backend hardware components";
