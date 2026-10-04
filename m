From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.event: 3.1.4 -> 3.1.6
Date: Sun, 04 Oct 2026 20:26:34 +0000
Message-ID: <570270.patch.634326796b53@nixpkgs.nixlore.dev>
In-Reply-To: <570270@nixpkgs.nixlore.dev>
References: <570270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570270/commits/634326796b53620c483a3819febd687607eb5b56
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/event/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/event/default.nix b/pkgs/development/php-packages/event/default.nix
index 73cbc62b1dd0..60b78d9003b6 100644
--- a/pkgs/development/php-packages/event/default.nix
+++ b/pkgs/development/php-packages/event/default.nix
@@ -9,8 +9,8 @@
 buildPecl {
   pname = "event";
 
-  version = "3.1.4";
-  sha256 = "sha256-XEyqc7wtzu4xCS/5GSE53yjpqA8RR63g3+hp2y5N39M=";
+  version = "3.1.6";
+  sha256 = "sha256-W3RVTGNwqujChMgRD+J+Bx0/ZjlTw+t2L/xCmwo8g6I=";
 
   configureFlags = [
     "--with-event-libevent-dir=${libevent.dev}"
