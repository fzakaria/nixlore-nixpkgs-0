From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ettercap: specify license
Date: Thu, 09 Oct 2025 10:20:32 +0000
Message-ID: <450238.patch.bc5e70013765@nixpkgs.nixlore.dev>
In-Reply-To: <450238@nixpkgs.nixlore.dev>
References: <450238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450238/commits/bc5e70013765a8709a186baabd550671a83e0ba1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/ettercap/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/et/ettercap/package.nix b/pkgs/by-name/et/ettercap/package.nix
index 52efa98ebdd8..2594ee53644a 100644
--- a/pkgs/by-name/et/ettercap/package.nix
+++ b/pkgs/by-name/et/ettercap/package.nix
@@ -88,7 +88,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://www.ettercap-project.org/";
     changelog = "https://github.com/Ettercap/ettercap/releases/tag/${src.tag}";
-    license = licenses.gpl2;
+    license = licenses.gpl2Plus;
     platforms = platforms.unix;
     maintainers = with maintainers; [ pSub ];
   };
