From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] python3Packages.time-machine: nixfmt
Date: Thu, 08 Oct 2026 18:10:11 +0000
Message-ID: <571813.patch.874ff252f100@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/874ff252f100bd3e1a1d932cbf78cbe712a56ed0
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/time-machine/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/time-machine/default.nix b/pkgs/development/python-modules/time-machine/default.nix
index 37b3a8503c71..2568dc6bbffe 100644
--- a/pkgs/development/python-modules/time-machine/default.nix
+++ b/pkgs/development/python-modules/time-machine/default.nix
@@ -45,7 +45,8 @@ buildPythonPackage (finalAttrs: {
     "test_destination_datetime_tzinfo_zoneinfo"
     "test_move_to_datetime_with_tzinfo_zoneinfo"
     "test_localtime_and_gmtime_match_datetime"
-  ] ++ lib.optionals stdenv.hostPlatform.is32bit [
+  ]
+  ++ lib.optionals stdenv.hostPlatform.is32bit [
     # FIXME(time32)
     "distant_destination"
     "test_fuzz"
