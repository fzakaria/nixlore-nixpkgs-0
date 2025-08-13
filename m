From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] powerdns-admin: add missing input
Date: Wed, 13 Aug 2025 18:14:43 +0000
Message-ID: <433448.patch.eca42f137b9a@nixpkgs.nixlore.dev>
In-Reply-To: <433448@nixpkgs.nixlore.dev>
References: <433448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433448/commits/eca42f137b9ac73e5fa6e0e65514486e7b7120d3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/powerdns-admin/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/po/powerdns-admin/package.nix b/pkgs/by-name/po/powerdns-admin/package.nix
index 7e18e8cdba14..d7dc896400e6 100644
--- a/pkgs/by-name/po/powerdns-admin/package.nix
+++ b/pkgs/by-name/po/powerdns-admin/package.nix
@@ -66,6 +66,8 @@ let
     werkzeug
     zipp
     zxcvbn
+    standard-imghdr
+
   ];
 
   all_patches = [
