From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.event: 3.2.0 -> 4.0.2
Date: Mon, 07 Dec 2026 05:42:16 +0000
Message-ID: <598616.patch.b45fd6b227ec@nixpkgs.nixlore.dev>
In-Reply-To: <598616@nixpkgs.nixlore.dev>
References: <598616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598616/commits/b45fd6b227eccbd0dc50ee3161c3d07172a01e4a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
