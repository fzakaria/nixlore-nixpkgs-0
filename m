From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_22: 22.23.4 -> 22.23.5
Date: Wed, 11 Nov 2026 16:41:32 +0000
Message-ID: <586805.patch.cc368858ca7a@nixpkgs.nixlore.dev>
In-Reply-To: <586805@nixpkgs.nixlore.dev>
References: <586805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586805/commits/cc368858ca7a000e1b3f014d94df9f0ea3b62391
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/v22.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v22.nix b/pkgs/development/web/nodejs/v22.nix
index 400953846b8f..99bcfc909258 100644
--- a/pkgs/development/web/nodejs/v22.nix
+++ b/pkgs/development/web/nodejs/v22.nix
@@ -19,8 +19,8 @@ let
       [ ];
 in
 buildNodejs {
-  version = "22.23.4";
-  sha256 = "7b9adc82d612d0a2a863d96c46de2292552e250cee51956ebbe0146c42aacae9";
+  version = "22.23.5";
+  sha256 = "6cce7c58bf058700c643944903d60a325e8c9ceede1f5c2c088b435f2ada091a";
   patches =
     (
       if (stdenv.hostPlatform.emulatorAvailable buildPackages) then
