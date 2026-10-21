From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_22: 22.23.3 -> 22.23.4
Date: Wed, 21 Oct 2026 10:53:25 +0000
Message-ID: <576781.patch.cb2177f999c5@nixpkgs.nixlore.dev>
In-Reply-To: <576781@nixpkgs.nixlore.dev>
References: <576781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576781/commits/cb2177f999c5a6b649f4fd8ffd4e990f1a6ad7fa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fb7f563bfe8c946201d132e50c9b0f526f983890)
---
 pkgs/development/web/nodejs/v22.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v22.nix b/pkgs/development/web/nodejs/v22.nix
index ebf756fc7c35..e68a58762f62 100644
--- a/pkgs/development/web/nodejs/v22.nix
+++ b/pkgs/development/web/nodejs/v22.nix
@@ -23,8 +23,8 @@ let
       [ ];
 in
 buildNodejs {
-  version = "22.23.3";
-  sha256 = "bd97093e1a1e9243338950c174a693a64d4e0926a9c6ce259962bc58d5e96909";
+  version = "22.23.4";
+  sha256 = "7b9adc82d612d0a2a863d96c46de2292552e250cee51956ebbe0146c42aacae9";
   patches =
     (
       if (stdenv.hostPlatform.emulatorAvailable buildPackages) then
