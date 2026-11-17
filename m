From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] phpExtensions.event: 3.1.6 -> 3.2.0
Date: Tue, 17 Nov 2026 15:26:34 +0000
Message-ID: <589556.patch.d7af4daf0039@nixpkgs.nixlore.dev>
In-Reply-To: <589556@nixpkgs.nixlore.dev>
References: <589556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589556/commits/d7af4daf0039fe02883de07c7348741a78b72323
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/event/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/event/default.nix b/pkgs/development/php-packages/event/default.nix
index 60b78d9003b6..a45350a202c0 100644
--- a/pkgs/development/php-packages/event/default.nix
+++ b/pkgs/development/php-packages/event/default.nix
@@ -9,8 +9,8 @@
 buildPecl {
   pname = "event";
 
-  version = "3.1.6";
-  sha256 = "sha256-W3RVTGNwqujChMgRD+J+Bx0/ZjlTw+t2L/xCmwo8g6I=";
+  version = "3.2.0";
+  sha256 = "sha256-+z1OPJ/ceRJSdPK0ZGFJKSPt7GtIntcHeXP35l9B3Bw=";
 
   configureFlags = [
     "--with-event-libevent-dir=${libevent.dev}"
