From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recoll: 1.43.9 -> 1.43.12
Date: Tue, 20 Jan 2026 02:21:43 +0000
Message-ID: <481832.patch.f0b2f271f334@nixpkgs.nixlore.dev>
In-Reply-To: <481832@nixpkgs.nixlore.dev>
References: <481832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481832/commits/f0b2f271f334128235a914c09bf8be38fa970a8c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/search/recoll/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/search/recoll/default.nix b/pkgs/applications/search/recoll/default.nix
index fc88a70ce5a8..2702e15fa539 100644
--- a/pkgs/applications/search/recoll/default.nix
+++ b/pkgs/applications/search/recoll/default.nix
@@ -75,11 +75,11 @@ in
 
 mkDerivation rec {
   pname = "recoll";
-  version = "1.43.9";
+  version = "1.43.12";
 
   src = fetchurl {
     url = "https://www.recoll.org/${pname}-${version}.tar.gz";
-    hash = "sha256-irloDtMO9CBvtI+oEicUOy2myrGskieWoqNk5eapzU8=";
+    hash = "sha256-PipTgAC6sgE7RVMD1S++YE7rzvO7j2D/lo0svJKoU+A=";
   };
 
   mesonFlags = [
