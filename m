From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nextcloud34: 34.0.4 -> 34.0.5
Date: Thu, 15 Oct 2026 09:22:58 +0000
Message-ID: <574368.patch.b2437375ec7f@nixpkgs.nixlore.dev>
In-Reply-To: <574368@nixpkgs.nixlore.dev>
References: <574368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574368/commits/b2437375ec7f6f91f1d952c438d6c81144e23d33
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 07f8674ab24f..6ca19b76ab63 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -63,8 +63,8 @@ in
   };
 
   nextcloud34 = generic {
-    version = "34.0.4";
-    hash = "sha256-APIm5jZPluCRirBhVxWPZmAbjO3CWvd39e5aMFb0K4M=";
+    version = "34.0.5";
+    hash = "sha256-BOw93fRlyfLCqebuXzm4GDmdTz1YFVb0HQhyvutZsKk=";
     packages = nextcloud34Packages;
   };
 
