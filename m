From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] phpExtensions.inotify: 3.0.0 -> 3.0.1
Date: Tue, 17 Nov 2026 15:26:36 +0000
Message-ID: <589556.patch.b6fe34f00065@nixpkgs.nixlore.dev>
In-Reply-To: <589556@nixpkgs.nixlore.dev>
References: <589556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589556/commits/b6fe34f00065fc888b860f50d9aee77d3419d123
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/inotify/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/inotify/default.nix b/pkgs/development/php-packages/inotify/default.nix
index b6d6826e88cf..c01873ab1d64 100644
--- a/pkgs/development/php-packages/inotify/default.nix
+++ b/pkgs/development/php-packages/inotify/default.nix
@@ -3,8 +3,8 @@
 buildPecl {
   pname = "inotify";
 
-  version = "3.0.0";
-  sha256 = "sha256-xxt4ZEwBFVecx5T1jnhEFEF1HXgEC52dGiI9Ppwtcj0=";
+  version = "3.0.1";
+  sha256 = "sha256-+7ckCrrlAuqPSzxoJkxkJftGZHQCqPk5FkgoRTlK0SQ=";
 
   doCheck = true;
 
