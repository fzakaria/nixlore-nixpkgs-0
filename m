From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_20: 20.19.3 -> 20.19.4
Date: Mon, 21 Jul 2025 07:31:28 +0000
Message-ID: <427083.patch.2e690421d67f@nixpkgs.nixlore.dev>
In-Reply-To: <427083@nixpkgs.nixlore.dev>
References: <427083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427083/commits/2e690421d67f2f93103ede8a6bd209dbcc7b4ef4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c2ca75772a01d57a960be1992ca6b369a29c16cf)
---
 pkgs/development/web/nodejs/v20.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v20.nix b/pkgs/development/web/nodejs/v20.nix
index 20ebe669387b..5294b31f31dd 100644
--- a/pkgs/development/web/nodejs/v20.nix
+++ b/pkgs/development/web/nodejs/v20.nix
@@ -18,8 +18,8 @@ let
 in
 buildNodejs {
   inherit enableNpm;
-  version = "20.19.3";
-  sha256 = "99be7b9d268d48b93be568a23240398ceacb0782dc7055b9972305c000b0e292";
+  version = "20.19.4";
+  sha256 = "b87fd7106013d3906706913ffc63a4403715fbb272c4f83ff4338527353eec0f";
   patches = [
     ./configure-emulator.patch
     ./configure-armv6-vfpv2.patch
