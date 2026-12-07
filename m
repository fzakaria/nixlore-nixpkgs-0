From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.event: 3.2.0 -> 4.0.2
Date: Mon, 07 Dec 2026 16:36:45 +0000
Message-ID: <598819.patch.c3f6c5099431@nixpkgs.nixlore.dev>
In-Reply-To: <598819@nixpkgs.nixlore.dev>
References: <598819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598819/commits/c3f6c50994311beadc51c195bf7653ebb77d6f05
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b45fd6b227eccbd0dc50ee3161c3d07172a01e4a)
---
 pkgs/development/php-packages/event/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/event/default.nix b/pkgs/development/php-packages/event/default.nix
index a45350a202c0..5dd66d32165d 100644
--- a/pkgs/development/php-packages/event/default.nix
+++ b/pkgs/development/php-packages/event/default.nix
@@ -9,8 +9,8 @@
 buildPecl {
   pname = "event";
 
-  version = "3.2.0";
-  sha256 = "sha256-+z1OPJ/ceRJSdPK0ZGFJKSPt7GtIntcHeXP35l9B3Bw=";
+  version = "4.0.2";
+  sha256 = "sha256-dnclj13DJHUrMQzXw8X2S682tJqJcIJHv+Cj0yGLAGk=";
 
   configureFlags = [
     "--with-event-libevent-dir=${libevent.dev}"
